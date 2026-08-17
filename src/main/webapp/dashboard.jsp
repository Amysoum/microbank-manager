<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="sn.isi.microbank.model.User" %>
<%
    User user = (User) request.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/");
        return;
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>MicroBank Manager - Tableau de bord</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="<%= request.getContextPath() %>/css/style.css" rel="stylesheet">
</head>
<body>

<div class="mb-layout">
    <jsp:include page="/WEB-INF/fragments/sidebar.jsp"/>

    <div class="mb-content">
        <div class="mb-topbar">
            <span class="text-muted"><%= user.getPrenom() %> <%= user.getNom() %></span>
            <span class="badge"><%= user.getRole() %></span>
            <a class="btn btn-danger btn-sm" href="<%= request.getContextPath() %>/logout">Deconnexion</a>
        </div>

        <div class="mb-content-inner">

            <h1 class="h4 mb-1" style="color:var(--mb-navy);">Tableau de bord</h1>
            <p class="text-muted mb-4">Vue d'ensemble de votre activite</p>

            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="mb-stat-card">
                        <div class="mb-stat-icon blue"><i class="bi bi-people-fill"></i></div>
                        <div class="stat-value"><%= request.getAttribute("totalClients") %></div>
                        <div class="stat-label">Clients</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-stat-card" style="border-left-color:var(--mb-green);">
                        <div class="mb-stat-icon green"><i class="bi bi-credit-card-2-front-fill"></i></div>
                        <div class="stat-value"><%= request.getAttribute("totalComptes") %></div>
                        <div class="stat-label">Comptes</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-stat-card" style="border-left-color:var(--mb-amber);">
                        <div class="mb-stat-icon amber"><i class="bi bi-arrow-left-right"></i></div>
                        <div class="stat-value"><%= request.getAttribute("operationsJour") %></div>
                        <div class="stat-label">Operations du jour</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="mb-stat-card" style="border-left-color:#7c3aed;">
                        <div class="mb-stat-icon purple"><i class="bi bi-cash-stack"></i></div>
                        <div class="stat-value" style="font-size:1.3rem;"><%= request.getAttribute("soldeTotal") %> FCFA</div>
                        <div class="stat-label">Solde total</div>
                    </div>
                </div>
            </div>

            <h2 class="h5 mb-3" style="color:var(--mb-navy);">Acces rapides</h2>

            <div class="row g-3">
                <div class="col-md-4">
                    <a class="card h-100" href="<%= request.getContextPath() %>/clients">
                        <div class="card-body d-flex align-items-center gap-3">
                            <i class="bi bi-people" style="font-size:1.8rem;color:var(--mb-blue);"></i>
                            <div>
                                <h5 class="mb-1" style="color:var(--mb-navy);">Clients</h5>
                                <p class="text-muted mb-0 small">Ajouter, modifier et gerer les clients</p>
                            </div>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a class="card h-100" href="<%= request.getContextPath() %>/accounts">
                        <div class="card-body d-flex align-items-center gap-3">
                            <i class="bi bi-credit-card-2-front" style="font-size:1.8rem;color:var(--mb-green);"></i>
                            <div>
                                <h5 class="mb-1" style="color:var(--mb-navy);">Comptes</h5>
                                <p class="text-muted mb-0 small">Consulter et gerer les comptes bancaires</p>
                            </div>
                        </div>
                    </a>
                </div>
                <div class="col-md-4">
                    <a class="card h-100" href="<%= request.getContextPath() %>/operations">
                        <div class="card-body d-flex align-items-center gap-3">
                            <i class="bi bi-arrow-left-right" style="font-size:1.8rem;color:var(--mb-amber);"></i>
                            <div>
                                <h5 class="mb-1" style="color:var(--mb-navy);">Operations</h5>
                                <p class="text-muted mb-0 small">Gerer les depots, retraits et virements</p>
                            </div>
                        </div>
                    </a>
                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>