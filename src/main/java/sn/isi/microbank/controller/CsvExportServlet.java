package sn.isi.microbank.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.microbank.dao.AccountDAO;
import sn.isi.microbank.dao.OperationDAO;
import sn.isi.microbank.model.Account;
import sn.isi.microbank.model.Operation;

import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet("/export-csv")
public class CsvExportServlet extends HttpServlet {

    private final AccountDAO accountDAO = new AccountDAO();
    private final OperationDAO operationDAO = new OperationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String compteIdParam = request.getParameter("compteId");

        if (compteIdParam == null || compteIdParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/operations");
            return;
        }

        Long compteId = Long.parseLong(compteIdParam);
        Account compte = accountDAO.findById(compteId);

        if (compte == null) {
            response.sendRedirect(request.getContextPath() + "/operations");
            return;
        }

        String typeParam = request.getParameter("type");
        Operation.Type type = null;
        if (typeParam != null && !typeParam.isEmpty()) {
            type = Operation.Type.valueOf(typeParam);
        }

        LocalDateTime dateDebut = parseDate(request.getParameter("du"), false);
        LocalDateTime dateFin = parseDate(request.getParameter("au"), true);
        BigDecimal montantMin = parseAmount(request.getParameter("montantMin"));
        BigDecimal montantMax = parseAmount(request.getParameter("montantMax"));

        List<Operation> operations = operationDAO.findByCompteFiltered(
                compteId, type, dateDebut, dateFin, montantMin, montantMax, 0, Integer.MAX_VALUE);

        response.setContentType("text/csv;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        response.setHeader("Content-Disposition",
                "attachment; filename=historique_" + compte.getNumeroCompte() + ".csv");

        PrintWriter writer = response.getWriter();

        writer.write('\uFEFF');

        writer.println("Date;Reference;Type;Montant;Description");

        for (Operation op : operations) {
            String date = String.format("%02d/%02d/%04d %02d:%02d",
                    op.getDateOperation().getDayOfMonth(),
                    op.getDateOperation().getMonthValue(),
                    op.getDateOperation().getYear(),
                    op.getDateOperation().getHour(),
                    op.getDateOperation().getMinute());

            String description = op.getDescription() != null ? op.getDescription().replace(";", ",") : "";

            writer.println(date + ";"
                    + op.getReference() + ";"
                    + op.getType() + ";"
                    + op.getMontant() + ";"
                    + description);
        }

        writer.flush();
    }

    private LocalDateTime parseDate(String value, boolean endOfDay) {
        if (value == null || value.isEmpty()) {
            return null;
        }
        LocalDate date = LocalDate.parse(value);
        return endOfDay ? date.atTime(23, 59, 59) : date.atStartOfDay();
    }

    private BigDecimal parseAmount(String value) {
        if (value == null || value.isEmpty()) {
            return null;
        }
        return new BigDecimal(value);
    }
}