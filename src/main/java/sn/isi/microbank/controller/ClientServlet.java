package sn.isi.microbank.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import sn.isi.microbank.dao.ClientDAO;
import sn.isi.microbank.model.Client;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/clients")
public class ClientServlet extends HttpServlet {

    private final ClientDAO clientDAO = new ClientDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            // Afficher le formulaire de modification
            if ("edit".equals(action)) {

                String idParam = request.getParameter("id");

                if (idParam != null && !idParam.isEmpty()) {
                    Long id = Long.parseLong(idParam);
                    Client client = clientDAO.findById(id);

                    if (client != null) {
                        request.setAttribute("client", client);
                    }
                }
            }

            // Supprimer
            if ("delete".equals(action)) {

                String idParam = request.getParameter("id");

                if (idParam != null && !idParam.isEmpty()) {
                    Long id = Long.parseLong(idParam);
                    clientDAO.delete(id);
                }

                response.sendRedirect(request.getContextPath() + "/clients");
                return;
            }

            // Recherche + pagination
            String search = request.getParameter("search");

            if (search == null) {
                search = "";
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

            List<Client> clients = clientDAO.search(search, page, size);

            long total = clientDAO.countSearch(search);

            int totalPages = (int) Math.ceil((double) total / size);

            request.setAttribute("clients", clients);
            request.setAttribute("search", search);
            request.setAttribute("page", page);
            request.setAttribute("size", size);
            request.setAttribute("total", total);
            request.setAttribute("totalPages", totalPages);

            request.getRequestDispatcher("/clients.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Erreur lors de la gestion des clients", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try {

            // AJOUT
            if ("add".equals(action)) {

                Client client = new Client();

                client.setNom(request.getParameter("nom"));
                client.setPrenom(request.getParameter("prenom"));
                client.setTelephone(request.getParameter("telephone"));
                client.setEmail(request.getParameter("email"));
                client.setAdresse(request.getParameter("adresse"));
                client.setNumeroPiece(request.getParameter("numeroPiece"));

                String dateNaissance =
                        request.getParameter("dateNaissance");

                if (dateNaissance != null && !dateNaissance.isEmpty()) {
                    client.setDateNaissance(
                            LocalDate.parse(dateNaissance)
                    );
                }

                clientDAO.save(client);

                response.sendRedirect(
                        request.getContextPath() + "/clients"
                );

                return;
            }

            // MODIFICATION
            if ("update".equals(action)) {

                String idParam = request.getParameter("id");

                if (idParam == null || idParam.isEmpty()) {
                    response.sendRedirect(
                            request.getContextPath() + "/clients"
                    );
                    return;
                }

                Long id = Long.parseLong(idParam);

                Client client = clientDAO.findById(id);

                if (client != null) {

                    client.setNom(request.getParameter("nom"));
                    client.setPrenom(request.getParameter("prenom"));
                    client.setTelephone(request.getParameter("telephone"));
                    client.setEmail(request.getParameter("email"));
                    client.setAdresse(request.getParameter("adresse"));
                    client.setNumeroPiece(
                            request.getParameter("numeroPiece")
                    );

                    String dateNaissance =
                            request.getParameter("dateNaissance");

                    if (dateNaissance != null
                            && !dateNaissance.isEmpty()) {

                        client.setDateNaissance(
                                LocalDate.parse(dateNaissance)
                        );
                    } else {
                        client.setDateNaissance(null);
                    }

                    clientDAO.update(client);
                }

                response.sendRedirect(
                        request.getContextPath() + "/clients"
                );

                return;
            }

            response.sendRedirect(
                    request.getContextPath() + "/clients"
            );

        } catch (Exception e) {
            throw new ServletException(
                    "Erreur lors de l'enregistrement du client",
                    e
            );
        }
    }
}