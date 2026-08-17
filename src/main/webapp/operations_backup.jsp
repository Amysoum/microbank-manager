<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Operations - MicroBank Manager</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark mb-navbar">
    <div class="container-fluid">
        <span class="navbar-brand">MicroBank Manager</span>
        <div class="d-flex align-items-center gap-2">
            <span class="text-white">${sessionScope.user.prenom} ${sessionScope.user.nom}</span>
            <span class="badge">${sessionScope.user.role}</span>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Deconnexion</a>
        </div>
    </div>
</nav>

<div class="container my-4">

    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-outline-secondary btn-sm mb-3">&larr; Retour au tableau de bord</a>

    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">${erreur}</div>
    </c:if>

    <div class="card mb-4">
        <div class="card-header bg-white">
            <h5 class="mb-0">Choisir un compte</h5>
        </div>
        <div class="card-body">
            <form method="get" action="${pageContext.request.contextPath}/operations" class="row g-3">
                <div class="col-md-8">
                    <select name="compteId" class="form-select" onchange="this.form.submit()">
                        <option value="">-- Selectionner un compte --</option>
                        <c:forEach var="a" items="${accounts}">
                            <option value="${a.id}" ${compte != null && compte.id == a.id ? 'selected' : ''}>
                                ${a.numeroCompte} - ${a.client.nom} ${a.client.prenom} (${a.type})
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-4">
                    <button type="submit" class="btn btn-primary w-100">Afficher</button>
                </div>
            </form>
        </div>
    </div>

    <c:if test="${compte != null}">

        <div class="card mb-4">
            <div class="card-body d-flex justify-content-between align-items-center flex-wrap">
                <div>
                    <h5 class="mb-1">${compte.numeroCompte} - ${compte.client.nom} ${compte.client.prenom}</h5>
                    <span class="badge ${compte.statut == 'ACTIF' ? 'bg-success' : 'bg-secondary'}">${compte.statut}</span>
                    <span class="text-muted ms-2">${compte.type}</span>
                </div>
                <div class="text-end">
                    <div class="fs-4 fw-bold text-primary">
                        <fmt:formatNumber value="${compte.solde}" type="number" groupingUsed="true"/> FCFA
                    </div>
                    <div class="text-muted">Solde actuel</div>
                </div>
            </div>
        </div>

        <div class="row mb-4">
            <div class="col-md-4">
                <div class="card h-100">
                    <div class="card-header bg-white">Depot</div>
                    <div class="card-body">
                        <form method="post" action="${pageContext.request.contextPath}/operations">
                            <input type="hidden" name="action" value="deposit">
                            <input type="hidden" name="compteId" value="${compte.id}">
                            <div class="mb-2">
                                <label class="form-label">Montant (FCFA)</label>
                                <input type="number" step="0.01" min="0.01" name="montant" class="form-control" required>
                            </div>
                            <div class="mb-2">
                                <label class="form-label">Description</label>
                                <input type="text" name="description" class="form-control">
                            </div>
                            <button type="submit" class="btn btn-success w-100">Deposer</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card h-100">
                    <div class="card-header bg-white">Retrait</div>
                    <div class="card-body">
                        <form method="post" action="${pageContext.request.contextPath}/operations">
                            <input type="hidden" name="action" value="withdraw">
                            <input type="hidden" name="compteId" value="${compte.id}">
                            <div class="mb-2">
                                <label class="form-label">Montant (FCFA)</label>
                                <input type="number" step="0.01" min="0.01" name="montant" class="form-control" required>
                            </div>
                            <div class="mb-2">
                                <label class="form-label">Description</label>
                                <input type="text" name="description" class="form-control">
                            </div>
                            <button type="submit" class="btn btn-warning w-100">Retirer</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card h-100">
                    <div class="card-header bg-white">Virement</div>
                    <div class="card-body">
                        <form method="post" action="${pageContext.request.contextPath}/operations">
                            <input type="hidden" name="action" value="transfer">
                            <input type="hidden" name="compteSourceId" value="${compte.id}">
                            <div class="mb-2">
                                <label class="form-label">Vers le compte</label>
                                <select name="compteDestId" class="form-select" required>
                                    <option value="">-- Choisir --</option>
                                    <c:forEach var="a" items="${accounts}">
                                        <c:if test="${a.id != compte.id}">
                                            <option value="${a.id}">${a.numeroCompte} - ${a.client.nom}</option>
                                        </c:if>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="mb-2">
                                <label class="form-label">Montant (FCFA)</label>
                                <input type="number" step="0.01" min="0.01" name="montant" class="form-control" required>
                            </div>
                            <div class="mb-2">
                                <label
<div class="card">
            <div class="card-header bg-white d-flex justify-content-between align-items-center">
                <h5 class="mb-0">Historique des operations</h5>
                <div>
                    <span class="text-muted me-3">${total} operation(s)</span>
                    <a href="${pageContext.request.contextPath}/statement?compteId=${compte.id}&du=${du}&au=${au}"
                       class="btn btn-outline-dark btn-sm" target="_blank">
                        Telecharger le releve PDF
                    </a>
                    <a href="${pageContext.request.contextPath}/export-csv?compteId=${compte.id}&type=${type}&du=${du}&au=${au}&montantMin=${montantMin}&montantMax=${montantMax}"
                       class="btn btn-outline-success btn-sm ms-1">
                        Exporter CSV
                    </a>
                </div>
            </div>
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead class="table-dark">
                    <tr>
                        <th>Date</th>
                        <th>Reference</th>
                        <th>Type</th>
                        <th>Montant</th>
                        <th>Description</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach var="op" items="${operations}">
                        <tr>
                            <td>
                                <c:if test="${op.dateOperation.dayOfMonth < 10}">0</c:if>${op.dateOperation.dayOfMonth}/<c:if test="${op.dateOperation.monthValue < 10}">0</c:if>${op.dateOperation.monthValue}/${op.dateOperation.year}
                                <c:if test="${op.dateOperation.hour < 10}">0</c:if>${op.dateOperation.hour}:<c:if test="${op.dateOperation.minute < 10}">0</c:if>${op.dateOperation.minute}
                            </td>
                            <td>${op.reference}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${op.type == 'DEPOT' || op.type == 'VIREMENT_RECU'}">
                                        <span class="badge bg-success">${op.type}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger">${op.type}</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${op.type == 'DEPOT' || op.type == 'VIREMENT_RECU'}">
                                        <span class="text-success">+<fmt:formatNumber value="${op.montant}" type="number" groupingUsed="true"/></span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-danger">-<fmt:formatNumber value="${op.montant}" type="number" groupingUsed="true"/></span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>${op.description}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty operations}">
                        <tr>
                            <td colspan="5" class="text-center text-muted py-3">Aucune operation trouvee.</td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <nav class="mt-3">
            <ul class="pagination">
                <c:forEach begin="0" end="${totalPages - 1}" var="p">
                    <li class="page-item ${p == page ? 'active' : ''}">
                        <a class="page-link" href="${pageContext.request.contextPath}/operations?compteId=${compte.id}&page=${p}&type=${type}&du=${du}&au=${au}&montantMin=${montantMin}&montantMax=${montantMax}">${p + 1}</a>
                    </li>
                </c:forEach>
            </ul>
        </nav>

    </c:if>

</div>

</body>
</html>