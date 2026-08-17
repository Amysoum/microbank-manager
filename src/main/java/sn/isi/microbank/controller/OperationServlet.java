package sn.isi.microbank.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.microbank.dao.AccountDAO;
import sn.isi.microbank.dao.OperationDAO;
import sn.isi.microbank.model.Account;
import sn.isi.microbank.model.Operation;
import sn.isi.microbank.model.User;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet("/operations")
public class OperationServlet extends HttpServlet {

    private final AccountDAO accountDAO = new AccountDAO();
    private final OperationDAO operationDAO = new OperationDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {
            List<Account> accounts = accountDAO.findAll(0, 1000);
            request.setAttribute("accounts", accounts);

            String compteIdParam = request.getParameter("compteId");

            if (compteIdParam != null && !compteIdParam.isEmpty()) {

                Long compteId = Long.parseLong(compteIdParam);
                Account compte = accountDAO.findById(compteId);

                if (compte != null) {

                    String typeParam = request.getParameter("type");
                    Operation.Type type = null;
                    if (typeParam != null && !typeParam.isEmpty()) {
                        type = Operation.Type.valueOf(typeParam);
                    }

                    LocalDateTime dateDebut = parseDate(request.getParameter("du"), false);
                    LocalDateTime dateFin = parseDate(request.getParameter("au"), true);

                    BigDecimal montantMin = parseAmount(request.getParameter("montantMin"));
                    BigDecimal montantMax = parseAmount(request.getParameter("montantMax"));

                    int page = 0;
                    int size = 10;

                    String pageParam = request.getParameter("page");
                    if (pageParam != null && !pageParam.isEmpty()) {
                        try {
                            page = Integer.parseInt(pageParam);
                        } catch (NumberFormatException e) {
                            page = 0;
                        }
                    }
                    if (page < 0) {
                        page = 0;
                    }

                    List<Operation> operations = operationDAO.findByCompteFiltered(
                            compteId, type, dateDebut, dateFin, montantMin, montantMax, page, size);

                    long total = operationDAO.countByCompteFiltered(
                            compteId, type, dateDebut, dateFin, montantMin, montantMax);

                    int totalPages = (int) Math.ceil((double) total / size);

                    request.setAttribute("compte", compte);
                    request.setAttribute("operations", operations);
                    request.setAttribute("page", page);
                    request.setAttribute("size", size);
                    request.setAttribute("total", total);
                    request.setAttribute("totalPages", totalPages);
                    request.setAttribute("type", typeParam);
                    request.setAttribute("du", request.getParameter("du"));
                    request.setAttribute("au", request.getParameter("au"));
                    request.setAttribute("montantMin", request.getParameter("montantMin"));
                    request.setAttribute("montantMax", request.getParameter("montantMax"));
                }
            }

            request.getRequestDispatcher("/operations.jsp").forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Erreur lors de la gestion des operations", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        try {

            if ("deposit".equals(action)) {

                Long compteId = Long.parseLong(request.getParameter("compteId"));
                BigDecimal montant = new BigDecimal(request.getParameter("montant"));
                String description = request.getParameter("description");

                operationDAO.deposit(compteId, montant, description, user.getId());

                response.sendRedirect(request.getContextPath() + "/operations?compteId=" + compteId);
                return;
            }

            if ("withdraw".equals(action)) {

                Long compteId = Long.parseLong(request.getParameter("compteId"));
                BigDecimal montant = new BigDecimal(request.getParameter("montant"));
                String description = request.getParameter("description");

                operationDAO.withdraw(compteId, montant, description, user.getId());

                response.sendRedirect(request.getContextPath() + "/operations?compteId=" + compteId);
                return;
            }

            if ("transfer".equals(action)) {

                Long compteSourceId = Long.parseLong(request.getParameter("compteSourceId"));
                Long compteDestId = Long.parseLong(request.getParameter("compteDestId"));
                BigDecimal montant = new BigDecimal(request.getParameter("montant"));
                String description = request.getParameter("description");

                operationDAO.transfer(compteSourceId, compteDestId, montant, description, user.getId());

                response.sendRedirect(request.getContextPath() + "/operations?compteId=" + compteSourceId);
                return;
            }

            response.sendRedirect(request.getContextPath() + "/operations");

        } catch (IllegalArgumentException | IllegalStateException e) {

            request.setAttribute("erreur", e.getMessage());
            doGet(request, response);

        } catch (Exception e) {
            throw new ServletException("Erreur lors de l'operation", e);
        }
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