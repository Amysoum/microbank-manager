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
<style>

/* =========================================================
   MICRO BANK MANAGER - GESTION DES COMPTES
   ========================================================= */

body {
    background: #f4f7fb !important;
    color: #0d3558 !important;
}

/* ---------- NAVBAR ---------- */

.mb-navbar {
    background: #123f66 !important;
    min-height: 88px !important;
    box-shadow: 0 3px 12px rgba(13,53,88,.12) !important;
}

.mb-navbar .navbar-brand {
    color: #fff !important;
    font-size: 28px !important;
    font-weight: 700 !important;
    display: flex !important;
    align-items: center !important;
    gap: 14px !important;
}

.brand-icon {
    width: 52px !important;
    height: 52px !important;
    border-radius: 14px !important;
    background: #fff !important;
    color: #123f66 !important;
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
    font-size: 27px !important;
}

.mb-user-chip {
    color: #fff !important;
    font-size: 16px !important;
    font-weight: 600 !important;
}

.mb-role-badge {
    background: #eaf2ff !important;
    color: #2878df !important;
    padding: 7px 12px !important;
    border-radius: 20px !important;
    font-size: 12px !important;
    font-weight: 700 !important;
}

.mb-logout-btn {
    color: #fff !important;
    text-decoration: none !important;
    padding: 10px 15px !important;
    border: 1px solid rgba(255,255,255,.35) !important;
    border-radius: 9px !important;
    font-weight: 600 !important;
}

.mb-logout-btn:hover {
    background: rgba(255,255,255,.12) !important;
    color: #fff !important;
}

/* ---------- CONTENEUR ---------- */

.container.px-4.py-3 {
    max-width: 1550px !important;
    padding-top: 38px !important;
    padding-bottom: 55px !important;
}

/* ---------- TITRE ---------- */

.mb-page-title {
    font-size: 34px !important;
    font-weight: 700 !important;
    color: #0d3558 !important;
    display: flex !important;
    align-items: center !important;
    gap: 15px !important;
}

.title-icon {
    width: 58px !important;
    height: 58px !important;
    border-radius: 15px !important;
    background: #eaf2ff !important;
    color: #2878df !important;
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
    font-size: 27px !important;
}

/* ---------- RETOUR DASHBOARD ---------- */

.mb-back-link {
    text-decoration: none !important;
    padding: 11px 17px !important;
    border-radius: 9px !important;
    font-weight: 600 !important;
    background: #fff !important;
    transition: .2s ease !important;
}

.mb-back-link:hover {
    background: #f0f5fa !important;
}

/* ---------- CARTES ---------- */

.mb-card {
    background: #fff !important;
    border: 1px solid #e1e8ef !important;
    border-radius: 17px !important;
    box-shadow: 0 5px 18px rgba(13,53,88,.07) !important;
}

/* ---------- TITRES DES CARTES ---------- */

.mb-card h5 {
    color: #0d3558 !important;
    font-size: 21px !important;
}

/* ---------- LABELS ---------- */

.mb-form-label {
    display: block !important;
    margin-bottom: 8px !important;
    color: #496b88 !important;
    font-size: 15px !important;
    font-weight: 600 !important;
}

/* ---------- CHAMPS ---------- */

.mb-form-control,
.form-control,
.form-select {
    min-height: 48px !important;
    border: 1px solid #d8e2ec !important;
    border-radius: 10px !important;
    color: #173f62 !important;
    font-size: 15px !important;
    background: #fff !important;
    box-shadow: none !important;
}

.mb-form-control:focus,
.form-control:focus,
.form-select:focus {
    border-color: #2878df !important;
    box-shadow: 0 0 0 3px rgba(40,120,223,.12) !important;
}

/* ---------- BOUTONS ---------- */

.mb-btn {
    min-height: 45px !important;
    border-radius: 9px !important;
    padding: 10px 18px !important;
    font-weight: 600 !important;
    font-size: 15px !important;
    transition: .2s ease !important;
}

.mb-btn-primary {
    background: #2878df !important;
    border-color: #2878df !important;
    color: #fff !important;
}

.mb-btn-primary:hover {
    background: #1f66c2 !important;
    border-color: #1f66c2 !important;
    color: #fff !important;
    transform: translateY(-1px);
}

.mb-btn-outline {
    background: #fff !important;
    border: 1px solid #cbd8e5 !important;
    color: #315b7c !important;
}

.mb-btn-outline:hover {
    background: #f1f6fb !important;
    color: #123f66 !important;
}

.mb-btn-sm {
    min-height: 39px !important;
    padding: 8px 14px !important;
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
    gap: 7px !important;
}

/* ---------- COMPTEUR ---------- */

.mb-badge-count {
    background: #eaf2ff !important;
    color: #2878df !important;
    border-radius: 20px !important;
    padding: 5px 11px !important;
    font-size: 13px !important;
    font-weight: 700 !important;
}

/* ---------- TABLEAU ---------- */

.mb-table {
    width: 100% !important;
    border-collapse: separate !important;
    border-spacing: 0 !important;
    font-size: 15px !important;
}

.mb-table thead th {
    background: #f3f7fb !important;
    color: #58728b !important;
    font-size: 13px !important;
    font-weight: 700 !important;
    text-transform: uppercase !important;
    letter-spacing: .4px !important;
    padding: 16px 15px !important;
    border-bottom: 1px solid #dfe7ef !important;
    white-space: nowrap !important;
}

.mb-table tbody td {
    padding: 18px 15px !important;
    color: #385a75 !important;
    border-bottom: 1px solid #edf1f5 !important;
    vertical-align: middle !important;
}

.mb-table tbody tr {
    transition: .15s ease !important;
}

.mb-table tbody tr:hover {
    background: #f8fbfe !important;
}

/* ---------- NUMERO COMPTE ---------- */

.mb-table tbody td:first-child {
    color: #2878df !important;
    font-weight: 700 !important;
    white-space: nowrap !important;
}

/* ---------- CLIENT ---------- */

.mb-table tbody td:nth-child(2) {
    color: #173f62 !important;
    font-weight: 600 !important;
}

/* ---------- TYPE ---------- */

.mb-table tbody td:nth-child(3) {
    font-weight: 600 !important;
}

.mb-table tbody td:nth-child(3)::first-letter {
    text-transform: uppercase;
}

/* ---------- SOLDE ---------- */

.mb-table tbody td:nth-child(4) {
    color: #0d3558 !important;
    font-weight: 700 !important;
    white-space: nowrap !important;
}

/* ---------- STATUT ---------- */

.mb-badge-actif {
    background: #e5f7ef !important;
    color: #109653 !important;
    border-radius: 20px !important;
    padding: 6px 12px !important;
    font-size: 12px !important;
    font-weight: 700 !important;
}

.mb-badge-inactif {
    background: #fff0f0 !important;
    color: #d9303e !important;
    border-radius: 20px !important;
    padding: 6px 12px !important;
    font-size: 12px !important;
    font-weight: 700 !important;
}

/* ---------- PAGINATION ---------- */

.mb-pagination .page-link {
    color: #2878df !important;
    border-color: #d8e2ec !important;
    border-radius: 8px !important;
    margin: 0 3px !important;
}

.mb-pagination .page-item.active .page-link {
    background: #2878df !important;
    border-color: #2878df !important;
    color: #fff !important;
}

/* ---------- ALERTE ---------- */

.mb-alert {
    border-radius: 10px !important;
    padding: 14px 18px !important;
}

/* ---------- RESPONSIVE ---------- */

@media (max-width: 1000px) {

    .container.px-4.py-3 {
        padding-left: 20px !important;
        padding-right: 20px !important;
    }

    .mb-navbar .navbar-brand {
        font-size: 22px !important;
    }

    .mb-page-title {
        font-size: 28px !important;
    }

    .table-responsive {
        overflow-x: auto !important;
    }
}

@media (max-width: 700px) {

    .mb-navbar .container-fluid {
        flex-wrap: wrap !important;
        gap: 12px !important;
        padding: 12px 15px !important;
    }

    .mb-user-chip,
    .mb-role-badge {
        display: none !important;
    }

    .mb-navbar .navbar-brand {
        font-size: 19px !important;
    }

    .mb-page-title {
        font-size: 24px !important;
    }
}

</style>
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

