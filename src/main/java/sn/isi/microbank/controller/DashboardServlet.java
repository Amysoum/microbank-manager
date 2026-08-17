package sn.isi.microbank.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import sn.isi.microbank.dao.AccountDAO;
import sn.isi.microbank.dao.ClientDAO;
import sn.isi.microbank.dao.OperationDAO;
import sn.isi.microbank.model.User;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final ClientDAO clientDAO = new ClientDAO();
    private final AccountDAO accountDAO = new AccountDAO();
    private final OperationDAO operationDAO = new OperationDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Vérifier la session
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        // Utilisateur connecté
        User user = (User) session.getAttribute("user");
        request.setAttribute("user", user);

        try {

            // ==============================
            // STATISTIQUES
            // ==============================

            long totalClients = clientDAO.countAll();

            long totalComptes = accountDAO.countAll();

            long operationsJour = operationDAO.countToday();

            BigDecimal soldeTotal = accountDAO.sumAllSoldes();

            if (soldeTotal == null) {
                soldeTotal = BigDecimal.ZERO;
            }

            // ==============================
            // ENVOI VERS dashboard.jsp
            // ==============================

            request.setAttribute("totalClients", totalClients);
            request.setAttribute("totalComptes", totalComptes);
            request.setAttribute("operationsJour", operationsJour);
            request.setAttribute("soldeTotal", soldeTotal);

            // ==============================
            // AFFICHER LE TABLEAU DE BORD
            // ==============================

            request.getRequestDispatcher("/dashboard.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            throw new ServletException(
                    "Erreur lors du chargement du tableau de bord",
                    e
            );
        }
    }
}