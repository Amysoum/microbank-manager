<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Clients - MicroBank Manager</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
<style>

/* =========================================================
   MICRO BANK MANAGER - PAGE CLIENTS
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
    color: #ffffff !important;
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
    background: #ffffff !important;
    color: #123f66 !important;
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
    font-size: 27px !important;
}

.mb-back-link {
    color: #ffffff !important;
    text-decoration: none !important;
    font-size: 17px !important;
    font-weight: 600 !important;
    padding: 12px 18px !important;
    border: 1px solid rgba(255,255,255,.35) !important;
    border-radius: 10px !important;
    transition: .2s ease !important;
}

.mb-back-link:hover {
    background: rgba(255,255,255,.12) !important;
    color: #ffffff !important;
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
    margin-bottom: 30px !important;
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

/* ---------- CARTES ---------- */

.mb-card {
    background: #ffffff !important;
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
.form-control {
    min-height: 48px !important;
    border: 1px solid #d8e2ec !important;
    border-radius: 10px !important;
    color: #173f62 !important;
    font-size: 15px !important;
    background: #ffffff !important;
    box-shadow: none !important;
}

textarea.mb-form-control {
    min-height: 85px !important;
    resize: vertical !important;
}

.mb-form-control:focus,
.form-control:focus {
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
    color: #ffffff !important;
}

.mb-btn-primary:hover {
    background: #1f66c2 !important;
    border-color: #1f66c2 !important;
    color: #ffffff !important;
    transform: translateY(-1px);
}

.mb-btn-outline {
    background: #ffffff !important;
    border: 1px solid #cbd8e5 !important;
    color: #315b7c !important;
}

.mb-btn-outline:hover {
    background: #f1f6fb !important;
    color: #123f66 !important;
}

.mb-btn-danger-outline {
    background: #ffffff !important;
    border: 1px solid #ef9a9a !important;
    color: #d9303e !important;
}

.mb-btn-danger-outline:hover {
    background: #fff1f1 !important;
    color: #c62835 !important;
}

.mb-btn-sm {
    min-height: 38px !important;
    width: 40px !important;
    padding: 7px !important;
    display: inline-flex !important;
    align-items: center !important;
    justify-content: center !important;
}

/* ---------- BADGE COMPTEUR ---------- */

.mb-badge-count {
    background: #eaf2ff !important;
    color: #2878df !important;
    border-radius: 20px !important;
    padding: 5px 11px !important;
    font-size: 13px !important;
    font-weight: 700 !important;
}

/* ---------- RECHERCHE ---------- */

.input-group-text {
    border-color: #d8e2ec !important;
    color: #6d879f !important;
    background: #ffffff !important;
}

.input-group .mb-form-control {
    border-left: none !important;
}

.input-group:focus-within .input-group-text {
    border-color: #2878df !important;
    color: #2878df !important;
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
    padding: 16px 14px !important;
    border-bottom: 1px solid #dfe7ef !important;
    white-space: nowrap !important;
}

.mb-table thead th:first-child {
    border-radius: 10px 0 0 0 !important;
}

.mb-table thead th:last-child {
    border-radius: 0 10px 0 0 !important;
}

.mb-table tbody td {
    padding: 17px 14px !important;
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

.mb-table tbody td:first-child {
    color: #2878df !important;
    font-weight: 700 !important;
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
    color: #ffffff !important;
}

.mb-pagination .page-item.disabled .page-link {
    color: #aab8c5 !important;
    background: #f5f7f9 !important;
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
        padding-left: 15px !important;
        padding-right: 15px !important;
    }

    .mb-back-link {
        font-size: 14px !important;
        padding: 9px 12px !important;
    }

    .brand-icon {
        width: 45px !important;
        height: 45px !important;
    }

    .mb-navbar .navbar-brand {
        font-size: 18px !important;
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
        <a class="mb-back-link" href="${pageContext.request.contextPath}/dashboard">
            <i class="bi bi-arrow-left"></i> Tableau de bord
        </a>
    </div>
</nav>

<div class="container px-4 py-3">

    <div class="mb-page-title">
        <span class="title-icon"><i class="bi bi-people-fill"></i></span>
        Gestion des clients
    </div>

    <c:if test="${not empty error}">
        <div class="mb-alert mb-alert-danger mb-3">
            <i class="bi bi-exclamation-triangle-fill"></i><c:out value="${error}" />
        </div>
    </c:if>

    <!-- Formulaire ajout / modification -->
    <div class="mb-card p-4 mb-4">
        <h5 class="mb-3 d-flex align-items-center gap-2" style="color: var(--mb-navy); font-weight:700;">
            <i class="bi ${not empty client ? 'bi-pencil-square' : 'bi-person-plus-fill'}" style="color: var(--mb-emerald);"></i>
            <c:choose>
                <c:when test="${not empty client}">Modifier le client</c:when>
                <c:otherwise>Ajouter un client</c:otherwise>
            </c:choose>
        </h5>

        <form method="post" action="${pageContext.request.contextPath}/clients">
            <input type="hidden" name="action" value="${not empty client ? 'update' : 'add'}">
            <c:if test="${not empty client}">
                <input type="hidden" name="id" value="${client.id}">
            </c:if>

            <div class="row g-3">
                <div class="col-md-6">
                    <label class="mb-form-label">Nom *</label>
                    <input type="text" name="nom" class="form-control mb-form-control" required value="${client.nom}">
                </div>
                <div class="col-md-6">
                    <label class="mb-form-label">Prenom *</label>
                    <input type="text" name="prenom" class="form-control mb-form-control" required value="${client.prenom}">
                </div>
                <div class="col-md-6">
                    <label class="mb-form-label">Date de naissance</label>
                    <input type="date" name="dateNaissance" class="form-control mb-form-control" value="${client.dateNaissance}">
                </div>
                <div class="col-md-6">
                    <label class="mb-form-label">Telephone *</label>
                    <input type="text" name="telephone" class="form-control mb-form-control" required value="${client.telephone}">
                </div>
                <div class="col-md-6">
                    <label class="mb-form-label">Email</label>
                    <input type="email" name="email" class="form-control mb-form-control" value="${client.email}">
                </div>
                <div class="col-md-6">
                    <label class="mb-form-label">Numero de piece</label>
                    <input type="text" name="numeroPiece" class="form-control mb-form-control" value="${client.numeroPiece}">
                </div>
                <div class="col-12">
                    <label class="mb-form-label">Adresse</label>
                    <textarea name="adresse" class="form-control mb-form-control" rows="2">${client.adresse}</textarea>
                </div>
            </div>

            <div class="mt-4 d-flex gap-2">
                <button type="submit" class="mb-btn mb-btn-primary">
                    <i class="bi bi-check-circle"></i>
                    <c:choose>
                        <c:when test="${not empty client}">Enregistrer les modifications</c:when>
                        <c:otherwise>Ajouter le client</c:otherwise>
                    </c:choose>
                </button>
                <c:if test="${not empty client}">
                    <a href="${pageContext.request.contextPath}/clients" class="mb-btn mb-btn-outline">
                        <i class="bi bi-x-circle"></i> Annuler
                    </a>
                </c:if>
            </div>
        </form>
    </div>

    <!-- Liste + recherche -->
    <div class="mb-card p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="mb-0 d-flex align-items-center gap-2" style="color: var(--mb-navy); font-weight:700;">
                <i class="bi bi-card-list" style="color: var(--mb-emerald);"></i>Liste des clients
                <span class="mb-badge mb-badge-count"><c:out value="${total}" /></span>
            </h5>
        </div>

        <form method="get" action="${pageContext.request.contextPath}/clients" class="row g-2 mb-3">
            <div class="col-md-8">
                <div class="input-group">
                    <span class="input-group-text bg-white" style="border-radius: var(--mb-radius-sm) 0 0 var(--mb-radius-sm); border-color: var(--mb-border);"><i class="bi bi-search"></i></span>
                    <input type="text" name="search" class="form-control mb-form-control"
                           placeholder="Rechercher par nom, prenom, telephone ou piece..."
                           value="${search}">
                </div>
            </div>
            <div class="col-md-2">
                <button type="submit" class="mb-btn mb-btn-primary w-100 justify-content-center">
                    <i class="bi bi-search"></i> Rechercher
                </button>
            </div>
            <div class="col-md-2">
                <a href="${pageContext.request.contextPath}/clients" class="mb-btn mb-btn-outline w-100 justify-content-center">Reinitialiser</a>
            </div>
        </form>

        <div class="table-responsive">
            <table class="table mb-table align-middle mb-0">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Nom</th>
                    <th>Prenom</th>
                    <th>Telephone</th>
                    <th>Email</th>
                    <th>Piece</th>
                    <th>Statut</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="c" items="${clients}">
                    <tr>
                        <td>C<c:out value="${c.id}" /></td>
                        <td><c:out value="${c.nom}" /></td>
                        <td><c:out value="${c.prenom}" /></td>
                        <td><c:out value="${c.telephone}" /></td>
                        <td><c:out value="${c.email}" /></td>
                        <td><c:out value="${c.numeroPiece}" /></td>
                        <td>
                            <span class="mb-badge ${c.statut == 'ACTIF' ? 'mb-badge-actif' : 'mb-badge-inactif'}">
                                <c:out value="${c.statut}" />
                            </span>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/clients?action=edit&id=${c.id}"
                               class="mb-btn mb-btn-outline mb-btn-sm" title="Modifier">
                                <i class="bi bi-pencil"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/clients?action=delete&id=${c.id}"
                               class="mb-btn mb-btn-danger-outline mb-btn-sm" title="Supprimer"
                               onclick="return confirm('Confirmer la suppression de ce client ?');">
                                <i class="bi bi-trash"></i>
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty clients}">
                    <tr><td colspan="8" class="text-center text-muted py-4">
                        <i class="bi bi-inbox fs-3 d-block mb-2"></i>Aucun client trouve.
                    </td></tr>
                </c:if>
                </tbody>
            </table>
        </div>

        <c:if test="${totalPages > 1}">
            <nav class="mt-3">
                <ul class="pagination mb-pagination justify-content-center">
                    <li class="page-item ${page == 0 ? 'disabled' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/clients?page=${page - 1}&search=${search}">
                            <i class="bi bi-chevron-left"></i>
                        </a>
                    </li>
                    <c:forEach begin="0" end="${totalPages - 1}" var="p">
                        <li class="page-item ${p == page ? 'active' : ''}">
                            <a class="page-link" href="${pageContext.request.contextPath}/clients?page=${p}&search=${search}"><c:out value="${p + 1}" /></a>
                        </li>
                    </c:forEach>
                    <li class="page-item ${page == totalPages - 1 ? 'disabled' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/clients?page=${page + 1}&search=${search}">
                            <i class="bi bi-chevron-right"></i>
                        </a>
                    </li>
                </ul>
            </nav>
        </c:if>
    </div>
</div>

</body>
</html>

