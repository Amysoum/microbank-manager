<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String uri = request.getRequestURI();
    String ctx = request.getContextPath();
%>
<div class="mb-sidebar">
    <div class="brand"><i class="bi bi-bank2"></i> MicroBank Manager</div>
    <nav>
        <a class="nav-link <%= uri.contains("/dashboard") ? "active" : "" %>" href="<%= ctx %>/dashboard">
            <i class="bi bi-speedometer2"></i> Tableau de bord
        </a>
        <a class="nav-link <%= uri.contains("/clients") ? "active" : "" %>" href="<%= ctx %>/clients">
            <i class="bi bi-people"></i> Clients
        </a>
        <a class="nav-link <%= uri.contains("/accounts") ? "active" : "" %>" href="<%= ctx %>/accounts">
            <i class="bi bi-credit-card-2-front"></i> Comptes
        </a>
        <a class="nav-link <%= uri.contains("/operations") ? "active" : "" %>" href="<%= ctx %>/operations">
            <i class="bi bi-arrow-left-right"></i> Operations
        </a>
    </nav>
</div>