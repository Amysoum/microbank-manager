package sn.isi.microbank.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import sn.isi.microbank.dao.AccountDAO;
import sn.isi.microbank.dao.ClientDAO;
import sn.isi.microbank.model.Account;
import sn.isi.microbank.model.Client;
import sn.isi.microbank.model.User;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/accounts")
public class AccountServlet extends HttpServlet {

    private final AccountDAO accountDAO = new AccountDAO();
    private final ClientDAO clientDAO = new ClientDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            if ("details".equals(action)) {

                String idParam = request.getParameter("id");

                if (idParam != null && !idParam.isEmpty()) {
                    Long id = Long.parseLong(idParam);
                    Account account = accountDAO.findById(id);

                    if (account != null) {
                        request.setAttribute("account", account);
                        request.getRequestDispatcher("/account-details.jsp")
                                .forward(request, response);
                        return;
                    }
                }

                response.sendRedirect(request.getContextPath() + "/accounts");
                return;
            }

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

            List<Account> accounts = accountDAO.findAll(page, size);
            long total = accountDAO.countAll();
            int totalPages = (int) Math.ceil((double) total / size);

            List<Client> clients = clientDAO.search("", 0, 1000);

            request.setAttribute("accounts", accounts);
            request.setAttribute("clients", clients);
            request.setAttribute("page", page);
            request.setAttribute("size", size);
            request.setAttribute("total", total);
            request.setAttribute("totalPages", totalPages);

            request.getRequestDispatcher("/accounts.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Erreur lors de la gestion des comptes", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try {

            if ("open".equals(action)) {

                String clientIdParam = request.getParameter("clientId");
                String typeParam = request.getParameter("type");
                String depotParam = request.getParameter("depotInitial");

                if (clientIdParam == null || clientIdParam.isEmpty()
                        || typeParam == null || typeParam.isEmpty()) {
                    request.setAttribute("erreur", "Client et type de compte obligatoires.");
                    doGet(request, response);
                    return;
                }

                Long clientId = Long.parseLong(clientIdParam);
                Account.Type type = Account.Type.valueOf(typeParam);

                BigDecimal depotInitial = BigDecimal.ZERO;
                if (depotParam != null && !depotParam.isEmpty()) {
                    depotInitial = new BigDecimal(depotParam);
                }

                HttpSession session = request.getSession();
                User user = (User) session.getAttribute("user");

                accountDAO.open(clientId, type, depotInitial, user.getId());

                response.sendRedirect(request.getContextPath() + "/accounts");
                return;
            }

            response.sendRedirect(request.getContextPath() + "/accounts");

        } catch (Exception e) {
            throw new ServletException("Erreur lors de l'ouverture du compte", e);
        }
    }
}