<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Comptes - MicroBank Manager</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>

<nav class="mb-navbar">
    <div class="container-fluid px-4 d-flex justify-content-between align-items-center">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
            <span class="brand-icon"><i class="bi bi-bank2"></i></span> MicroBank Manager
        </a>
        <div class="d-flex align-items-center gap-3">
            <span class="mb-user-chip">
                <i class="bi bi-person-circle"></i> ${sessionScope.user.prenom} ${sessionScope.user.nom}
            </span>
            <span class="mb-role-badge">${sessionScope.user.role}</span>
            <a href="${pageContext.request.contextPath}/logout" class="mb-logout-btn">
                <i class="bi bi-box-arrow-right"></i> Deconnexion
            </a>
        </div>
    </div>
</nav>

<div class="container px-4 py-3">

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div class="mb-page-title mb-0">
            <span class="title-icon"><i class="bi bi-wallet2"></i></span>
            Gestion des comptes
        </div>
        <a href="${pageContext.request.contextPath}/dashboard" class="mb-back-link" style="color: var(--mb-navy) !important; border-color: var(--mb-border);">
            <i class="bi bi-arrow-left"></i> Tableau de bord
        </a>
    </div>

    <c:if test="${not empty erreur}">
        <div class="mb-alert mb-alert-danger mb-3">
            <i class="bi bi-exclamation-triangle-fill"></i>${erreur}
        </div>
    </c:if>

    <div class="mb-card p-4 mb-4">
        <h5 class="mb-3 d-flex align-items-center gap-2" style="color: var(--mb-navy); font-weight:700;">
            <i class="bi bi-plus-circle" style="color: var(--mb-emerald);"></i>Ouvrir un compte
        </h5>
        <form method="post" action="${pageContext.request.contextPath}/accounts" class="row g-3">
            <input type="hidden" name="action" value="open">

            <div class="col-md-4">
                <label class="mb-form-label">Client</label>
                <select name="clientId" class="form-select mb-form-control" required>
                    <option value="">-- Choisir un client --</option>
                    <c:forEach var="c" items="${clients}">
                        <option value="${c.id}">${c.nom} ${c.prenom}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="col-md-3">
                <label class="mb-form-label">Type de compte</label>
                <select name="type" class="form-select mb-form-control" required>
                    <option value="COURANT">Compte courant</option>
                    <option value="EPARGNE">Compte epargne</option>
                </select>
            </div>

            <div class="col-md-3">
                <label class="mb-form-label">Depot initial (FCFA)</label>
                <input type="number" step="0.01" min="0" name="depotInitial" class="form-control mb-form-control" value="0">
            </div>

            <div class="col-md-2 d-flex align-items-end">
                <button type="submit" class="mb-btn mb-btn-primary w-100 justify-content-center">
                    <i class="bi bi-check-circle"></i> Creer
                </button>
            </div>
        </form>
    </div>

    <div class="mb-card p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="mb-0 d-flex align-items-center gap-2" style="color: var(--mb-navy); font-weight:700;">
                <i class="bi bi-card-list" style="color: var(--mb-emerald);"></i>Liste des comptes
                <span class="mb-badge mb-badge-count">${total}</span>
            </h5>
        </div>

        <div class="table-responsive">
            <table class="table mb-table align-middle mb-0">
                <thead>
                <tr>
                    <th>N Compte</th>
                    <th>Client</th>
                    <th>Type</th>
                    <th>Solde</th>
                    <th>Statut</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="a" items="${accounts}">
                    <tr>
                        <td>${a.numeroCompte}</td>
                        <td>${a.client.nom} ${a.client.prenom}</td>
                        <td>${a.type}</td>
                        <td><fmt:formatNumber value="${a.solde}" type="number" groupingUsed="true"/> FCFA</td>
                        <td>
                            <span class="mb-badge ${a.statut == 'ACTIF' ? 'mb-badge-actif' : 'mb-badge-inactif'}">${a.statut}</span>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/accounts?action=details&id=${a.id}"
                               class="mb-btn mb-btn-outline mb-btn-sm">
                                <i class="bi bi-eye"></i> Voir
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty accounts}">
                    <tr>
                        <td colspan="6" class="text-center text-muted py-4">
                            <i class="bi bi-inbox fs-3 d-block mb-2"></i>Aucun compte trouve.
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>

        <c:if test="${totalPages > 1}">
            <nav class="mt-3">
                <ul class="pagination mb-pagination justify-content-center">
                    <c:forEach begin="0" end="${totalPages - 1}" var="p">
                        <li class="page-item ${p == page ? 'active' : ''}">
                            <a class="page-link" href="${pageContext.request.contextPath}/accounts?page=${p}">${p + 1}</a>
                        </li>
                    </c:forEach>
                </ul>
            </nav>
        </c:if>
    </div>

</div>

</body>
</html>
