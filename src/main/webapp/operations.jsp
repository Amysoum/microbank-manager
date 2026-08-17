<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Opérations - MicroBank Manager</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">

    <style>
        .operations-header {
            background: linear-gradient(135deg, #003366, #0056b3);
            color: white;
            border-radius: 18px;
            padding: 25px 30px;
            margin-bottom: 25px;
            box-shadow: 0 8px 25px rgba(0,0,0,.10);
        }

        .operations-header h2 {
            margin: 0;
            font-weight: 700;
        }

        .account-selector {
            border: 0;
            border-radius: 16px;
            box-shadow: 0 5px 20px rgba(0,0,0,.08);
        }

        .account-selector .card-body {
            padding: 25px;
        }

        .selected-account {
            background: white;
            border-radius: 18px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,.08);
            border-left: 5px solid #198754;
        }

        .account-number {
            color: #003366;
            font-weight: 800;
            font-size: 1.25rem;
        }

        .balance {
            color: #003366;
            font-size: 2rem;
            font-weight: 800;
        }

        .operation-card {
            border: 0;
            border-radius: 18px;
            overflow: hidden;
            height: 100%;
            box-shadow: 0 5px 20px rgba(0,0,0,.08);
            transition: .2s;
        }

        .operation-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 28px rgba(0,0,0,.12);
        }

        .operation-card .card-header {
            padding: 18px 20px;
            font-weight: 700;
            border: 0;
            background: white;
        }

        .deposit-header {
            color: #198754;
            border-top: 4px solid #198754 !important;
        }

        .withdraw-header {
            color: #dc3545;
            border-top: 4px solid #dc3545 !important;
        }

        .transfer-header {
            color: #0d6efd;
            border-top: 4px solid #0d6efd !important;
        }

        .operation-icon {
            width: 42px;
            height: 42px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            margin-right: 10px;
        }

        .icon-deposit {
            background: #e8f7ef;
            color: #198754;
        }

        .icon-withdraw {
            background: #fdebec;
            color: #dc3545;
        }

        .icon-transfer {
            background: #e8f1ff;
            color: #0d6efd;
        }

        .history-card {
            border: 0;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,.08);
        }

        .history-header {
            padding: 20px 25px;
            background: white;
        }

        .history-table thead th {
            background: #003366;
            color: white;
            border: 0;
            padding: 14px;
            white-space: nowrap;
        }

        .history-table tbody td {
            padding: 14px;
            vertical-align: middle;
        }

        .history-table tbody tr:hover {
            background: #f7f9fc;
        }

        .btn-operation {
            border-radius: 10px;
            font-weight: 600;
            padding: 10px 15px;
        }

        .form-control,
        .form-select {
            border-radius: 10px;
            padding: 11px 13px;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 .2rem rgba(13,110,253,.12);
        }
    </style>
</head>

<body>

<nav class="mb-navbar">
    <div class="container-fluid px-4 d-flex justify-content-between align-items-center">

        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
            <span class="brand-icon">
                <i class="bi bi-bank2"></i>
            </span>
            MicroBank Manager
        </a>

        <div class="d-flex align-items-center gap-3">
            <span class="mb-user-chip">
                <i class="bi bi-person-circle"></i>
                ${sessionScope.user.prenom} ${sessionScope.user.nom}
            </span>

            <span class="mb-role-badge">
                ${sessionScope.user.role}
            </span>

            <a href="${pageContext.request.contextPath}/logout"
               class="mb-logout-btn">
                <i class="bi bi-box-arrow-right"></i>
                Deconnexion
            </a>
        </div>

    </div>
</nav>

<div class="container px-4 py-4">

    <div class="operations-header d-flex justify-content-between align-items-center flex-wrap gap-3">

        <div>
            <div class="d-flex align-items-center gap-2 mb-2">
                <i class="bi bi-arrow-left-right fs-3"></i>
                <h2>Gestion des opérations</h2>
            </div>

            <p class="mb-0 opacity-75">
                Effectuez vos dépôts, retraits et virements en toute simplicité.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/dashboard"
           class="btn btn-light">
            <i class="bi bi-arrow-left"></i>
            Tableau de bord
        </a>

    </div>

    <c:if test="${not empty erreur}">
        <div class="alert alert-danger shadow-sm">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>
            ${erreur}
        </div>
    </c:if>

    <!-- SELECTION DU COMPTE -->
    <div class="card account-selector mb-4">

        <div class="card-body">

            <h5 class="fw-bold mb-3" style="color:#003366;">
                <i class="bi bi-wallet2 me-2"></i>
                Choisir un compte
            </h5>

            <form method="get"
                  action="${pageContext.request.contextPath}/operations"
                  class="row g-3">

                <div class="col-md-9">

                    <select name="compteId"
                            class="form-select"
                            onchange="this.form.submit()">

                        <option value="">
                            -- Selectionner un compte --
                        </option>

                        <c:forEach var="a" items="${accounts}">

                            <option value="${a.id}"
                                ${compte != null && compte.id == a.id ? 'selected' : ''}>

                                ${a.numeroCompte} -
                                ${a.client.nom} ${a.client.prenom}
                                (${a.type})

                            </option>

                        </c:forEach>

                    </select>

                </div>

                <div class="col-md-3">

                    <button type="submit"
                            class="btn btn-primary w-100 btn-operation">

                        <i class="bi bi-eye me-1"></i>
                        Afficher

                    </button>

                </div>

            </form>

        </div>

    </div>

    <c:if test="${compte != null}">

        <!-- COMPTE SELECTIONNE -->
        <div class="selected-account mb-4">

            <div class="row align-items-center">

                <div class="col-md-7">

                    <div class="account-number">
                        <i class="bi bi-credit-card-2-front me-2"></i>
                        ${compte.numeroCompte}
                    </div>

                    <div class="fs-5 fw-semibold mt-1">
                        ${compte.client.nom} ${compte.client.prenom}
                    </div>

                    <div class="mt-2">

                        <span class="badge bg-success">
                            <i class="bi bi-check-circle me-1"></i>
                            ${compte.statut}
                        </span>

                        <span class="badge bg-light text-dark ms-1">
                            ${compte.type}
                        </span>

                    </div>

                </div>

                <div class="col-md-5 text-md-end mt-3 mt-md-0">

                    <div class="text-muted small">
                        Solde actuel
                    </div>

                    <div class="balance">

                        <fmt:formatNumber
                            value="${compte.solde}"
                            type="number"
                            groupingUsed="true"/>

                        FCFA

                    </div>

                </div>

            </div>

        </div>

        <!-- OPERATIONS -->
        <div class="row g-4 mb-4">

            <!-- DEPOT -->
            <div class="col-lg-4">

                <div class="card operation-card">

                    <div class="card-header deposit-header">

                        <span class="operation-icon icon-deposit">
                            <i class="bi bi-plus-lg"></i>
                        </span>

                        Dépôt

                    </div>

                    <div class="card-body p-4">

                        <form method="post"
                              action="${pageContext.request.contextPath}/operations">

                            <input type="hidden"
                                   name="action"
                                   value="deposit">

                            <input type="hidden"
                                   name="compteId"
                                   value="${compte.id}">

                            <div class="mb-3">

                                <label class="form-label fw-semibold">
                                    Montant (FCFA)
                                </label>

                                <input type="number"
                                       step="0.01"
                                       min="0.01"
                                       name="montant"
                                       class="form-control"
                                       placeholder="Ex : 100000"
                                       required>

                            </div>

                            <div class="mb-3">

                                <label class="form-label fw-semibold">
                                    Description
                                </label>

                                <input type="text"
                                       name="description"
                                       class="form-control"
                                       placeholder="Motif du dépôt">

                            </div>

                            <button type="submit"
                                    class="btn btn-success w-100 btn-operation">

                                <i class="bi bi-plus-circle me-1"></i>
                                Effectuer le dépôt

                            </button>

                        </form>

                    </div>

                </div>

            </div>

            <!-- RETRAIT -->
            <div class="col-lg-4">

                <div class="card operation-card">

                    <div class="card-header withdraw-header">

                        <span class="operation-icon icon-withdraw">
                            <i class="bi bi-dash-lg"></i>
                        </span>

                        Retrait

                    </div>

                    <div class="card-body p-4">

                        <form method="post"
                              action="${pageContext.request.contextPath}/operations">

                            <input type="hidden"
                                   name="action"
                                   value="withdraw">

                            <input type="hidden"
                                   name="compteId"
                                   value="${compte.id}">

                            <div class="mb-3">

                                <label class="form-label fw-semibold">
                                    Montant (FCFA)
                                </label>

                                <input type="number"
                                       step="0.01"
                                       min="0.01"
                                       name="montant"
                                       class="form-control"
                                       placeholder="Ex : 50000"
                                       required>

                            </div>

                            <div class="mb-3">

                                <label class="form-label fw-semibold">
                                    Description
                                </label>

                                <input type="text"
                                       name="description"
                                       class="form-control"
                                       placeholder="Motif du retrait">

                            </div>

                            <button type="submit"
                                    class="btn btn-danger w-100 btn-operation">

                                <i class="bi bi-dash-circle me-1"></i>
                                Effectuer le retrait

                            </button>

                        </form>

                    </div>

                </div>

            </div>

            <!-- VIREMENT -->
            <div class="col-lg-4">

                <div class="card operation-card">

                    <div class="card-header transfer-header">

                        <span class="operation-icon icon-transfer">
                            <i class="bi bi-arrow-left-right"></i>
                        </span>

                        Virement

                    </div>

                    <div class="card-body p-4">

                        <form method="post"
                              action="${pageContext.request.contextPath}/operations">

                            <input type="hidden"
                                   name="action"
                                   value="transfer">

                            <input type="hidden"
                                   name="compteSourceId"
                                   value="${compte.id}">

                            <div class="mb-3">

                                <label class="form-label fw-semibold">
                                    Vers le compte
                                </label>

                                <select name="compteDestId"
                                        class="form-select"
                                        required>

                                    <option value="">
                                        -- Choisir le compte destinataire --
                                    </option>

                                    <c:forEach var="a" items="${accounts}">

                                        <c:if test="${a.id != compte.id}">

                                            <option value="${a.id}">
                                                ${a.numeroCompte} -
                                                ${a.client.nom} ${a.client.prenom}
                                            </option>

                                        </c:if>

                                    </c:forEach>

                                </select>

                            </div>

                            <div class="mb-3">

                                <label class="form-label fw-semibold">
                                    Montant (FCFA)
                                </label>

                                <input type="number"
                                       step="0.01"
                                       min="0.01"
                                       name="montant"
                                       class="form-control"
                                       placeholder="Ex : 100000"
                                       required>

                            </div>

                            <div class="mb-3">

                                <label class="form-label fw-semibold">
                                    Description
                                </label>

                                <input type="text"
                                       name="description"
                                       class="form-control"
                                       placeholder="Motif du virement">

                            </div>

                            <button type="submit"
                                    class="btn btn-primary w-100 btn-operation">

                                <i class="bi bi-send me-1"></i>
                                Effectuer le virement

                            </button>

                        </form>

                    </div>

                </div>

            </div>

        </div>

        <!-- HISTORIQUE -->
        <div class="card history-card">

            <div class="history-header d-flex justify-content-between align-items-center flex-wrap gap-3">

                <div>

                    <h5 class="mb-1 fw-bold" style="color:#003366;">
                        <i class="bi bi-clock-history me-2"></i>
                        Historique des opérations
                    </h5>

                    <span class="text-muted">
                        ${total} opération(s)
                    </span>

                </div>

                <div class="d-flex gap-2">

                    <a href="${pageContext.request.contextPath}/statement?compteId=${compte.id}&du=${du}&au=${au}"
                       class="btn btn-outline-dark btn-sm"
                       target="_blank">

                        <i class="bi bi-file-earmark-pdf me-1"></i>
                        Relevé PDF

                    </a>

                    <a href="${pageContext.request.contextPath}/export-csv?compteId=${compte.id}&type=${type}&du=${du}&au=${au}&montantMin=${montantMin}&montantMax=${montantMax}"
                       class="btn btn-outline-success btn-sm">

                        <i class="bi bi-filetype-csv me-1"></i>
                        Export CSV

                    </a>

                </div>

            </div>

            <div class="table-responsive">

                <table class="table history-table mb-0">

                    <thead>

                    <tr>
                        <th>Date</th>
                        <th>Référence</th>
                        <th>Type</th>
                        <th>Montant</th>
                        <th>Description</th>
                    </tr>

                    </thead>

                    <tbody>

                    <c:forEach var="op" items="${operations}">

                        <tr>

                            <td>

                                <c:if test="${op.dateOperation.dayOfMonth < 10}">0</c:if>${op.dateOperation.dayOfMonth}/
                                <c:if test="${op.dateOperation.monthValue < 10}">0</c:if>${op.dateOperation.monthValue}/
                                ${op.dateOperation.year}

                                <br>

                                <small class="text-muted">

                                    <c:if test="${op.dateOperation.hour < 10}">0</c:if>${op.dateOperation.hour}:
                                    <c:if test="${op.dateOperation.minute < 10}">0</c:if>${op.dateOperation.minute}

                                </small>

                            </td>

                            <td>
                                <span class="fw-semibold">
                                    ${op.reference}
                                </span>
                            </td>

                            <td>

                                <c:choose>

                                    <c:when test="${op.type == 'DEPOT' || op.type == 'VIREMENT_RECU'}">

                                        <span class="badge bg-success">
                                            <i class="bi bi-arrow-down-circle me-1"></i>
                                            ${op.type}
                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="badge bg-danger">
                                            <i class="bi bi-arrow-up-circle me-1"></i>
                                            ${op.type}
                                        </span>

                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <td>

                                <c:choose>

                                    <c:when test="${op.type == 'DEPOT' || op.type == 'VIREMENT_RECU'}">

                                        <span class="fw-bold text-success">

                                            +
                                            <fmt:formatNumber
                                                value="${op.montant}"
                                                type="number"
                                                groupingUsed="true"/>

                                            FCFA

                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="fw-bold text-danger">

                                            -
                                            <fmt:formatNumber
                                                value="${op.montant}"
                                                type="number"
                                                groupingUsed="true"/>

                                            FCFA

                                        </span>

                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <td>
                                ${op.description}
                            </td>

                        </tr>

                    </c:forEach>

                    <c:if test="${empty operations}">

                        <tr>

                            <td colspan="5"
                                class="text-center text-muted py-5">

                                <i class="bi bi-inbox fs-1 d-block mb-2"></i>

                                Aucune opération trouvée.

                            </td>

                        </tr>

                    </c:if>

                    </tbody>

                </table>

            </div>

        </div>

        <c:if test="${totalPages > 1}">

            <nav class="mt-4">

                <ul class="pagination justify-content-center">

                    <c:forEach begin="0"
                               end="${totalPages - 1}"
                               var="p">

                        <li class="page-item ${p == page ? 'active' : ''}">

                            <a class="page-link"
                               href="${pageContext.request.contextPath}/operations?compteId=${compte.id}&page=${p}&type=${type}&du=${du}&au=${au}&montantMin=${montantMin}&montantMax=${montantMax}">

                                ${p + 1}

                            </a>

                        </li>

                    </c:forEach>

                </ul>

            </nav>

        </c:if>

    </c:if>

</div>

</body>
</html>
