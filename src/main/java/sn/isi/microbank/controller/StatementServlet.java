package sn.isi.microbank.controller;

import com.itextpdf.kernel.colors.ColorConstants;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Cell;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Table;
import com.itextpdf.layout.properties.TextAlignment;
import com.itextpdf.layout.properties.UnitValue;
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
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet("/statement")
public class StatementServlet extends HttpServlet {

    private final AccountDAO accountDAO = new AccountDAO();
    private final OperationDAO operationDAO = new OperationDAO();

    private static final DateTimeFormatter DATE_FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter DATETIME_FMT = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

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

        LocalDateTime dateDebut = parseDate(request.getParameter("du"), false);
        LocalDateTime dateFin = parseDate(request.getParameter("au"), true);

        List<Operation> operations = operationDAO.findForStatement(compteId, dateDebut, dateFin);

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition",
                "attachment; filename=releve_" + compte.getNumeroCompte() + ".pdf");

        try {
            PdfWriter writer = new PdfWriter(response.getOutputStream());
            PdfDocument pdf = new PdfDocument(writer);
            Document document = new Document(pdf);

            document.add(new Paragraph("MICROBANK")
                    .setBold()
                    .setFontSize(20)
                    .setTextAlignment(TextAlignment.CENTER));

            document.add(new Paragraph("RELEVE DE COMPTE")
                    .setBold()
                    .setFontSize(14)
                    .setTextAlignment(TextAlignment.CENTER)
                    .setMarginBottom(20));

            document.add(new Paragraph("Client : " + compte.getClient().getNom() + " " + compte.getClient().getPrenom()));
            document.add(new Paragraph("Compte : " + compte.getNumeroCompte()));
            document.add(new Paragraph("Type : " + compte.getType()));

            String periode = (dateDebut != null ? dateDebut.toLocalDate().format(DATE_FMT) : "Debut")
                    + " - "
                    + (dateFin != null ? dateFin.toLocalDate().format(DATE_FMT) : LocalDate.now().format(DATE_FMT));
            document.add(new Paragraph("Periode : " + periode).setMarginBottom(15));

            Table table = new Table(UnitValue.createPercentArray(new float[]{2, 2, 2, 2, 4}))
                    .useAllAvailableWidth();

            addHeaderCell(table, "Date");
            addHeaderCell(table, "Reference");
            addHeaderCell(table, "Type");
            addHeaderCell(table, "Montant");
            addHeaderCell(table, "Description");

            BigDecimal totalDepots = BigDecimal.ZERO;
            BigDecimal totalRetraits = BigDecimal.ZERO;

            for (Operation op : operations) {
                table.addCell(new Cell().add(new Paragraph(op.getDateOperation().format(DATETIME_FMT))));
                table.addCell(new Cell().add(new Paragraph(op.getReference())));
                table.addCell(new Cell().add(new Paragraph(op.getType().toString())));
boolean isCredit = op.getType() == Operation.Type.DEPOT
                        || op.getType() == Operation.Type.VIREMENT_RECU;

                String signe = isCredit ? "+" : "-";
                table.addCell(new Cell().add(new Paragraph(signe + op.getMontant())));
                table.addCell(new Cell().add(new Paragraph(op.getDescription() != null ? op.getDescription() : "")));

                if (isCredit) {
                    totalDepots = totalDepots.add(op.getMontant());
                } else {
                    totalRetraits = totalRetraits.add(op.getMontant());
                }
            }

            document.add(table);

            document.add(new Paragraph(" "));
            document.add(new Paragraph("Total des depots : " + totalDepots + " FCFA"));
            document.add(new Paragraph("Total des retraits : " + totalRetraits + " FCFA"));

            document.add(new Paragraph("Solde final : " + compte.getSolde() + " FCFA")
                    .setBold()
                    .setFontSize(13)
                    .setFontColor(ColorConstants.DARK_GRAY)
                    .setMarginTop(10));

            document.close();

        } catch (Exception e) {
            throw new ServletException("Erreur lors de la generation du PDF", e);
        }
    }

    private LocalDateTime parseDate(String value, boolean endOfDay) {
        if (value == null || value.isEmpty()) {
            return null;
        }
        LocalDate date = LocalDate.parse(value);
        return endOfDay ? date.atTime(23, 59, 59) : date.atStartOfDay();
    }

    private void addHeaderCell(Table table, String text) {
        table.addHeaderCell(new Cell()
                .add(new Paragraph(text).setBold())
                .setBackgroundColor(ColorConstants.DARK_GRAY)
                .setFontColor(ColorConstants.WHITE));
    }
}