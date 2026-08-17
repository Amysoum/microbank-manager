<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="sn.isi.microbank.model.User" %>

<%
    User user = (User) request.getAttribute("user");

    Object clientsObj = request.getAttribute("totalClients");
    Object comptesObj = request.getAttribute("totalComptes");
    Object operationsObj = request.getAttribute("operationsJour");
    Object soldeObj = request.getAttribute("soldeTotal");

    long totalClients = clientsObj != null
            ? ((Number) clientsObj).longValue()
            : 0;

    long totalComptes = comptesObj != null
            ? ((Number) comptesObj).longValue()
            : 0;

    long operationsJour = operationsObj != null
            ? ((Number) operationsObj).longValue()
            : 0;

    String soldeTotal = soldeObj != null
            ? String.valueOf(soldeObj)
            : "0.00";

    String nomUtilisateur = "Utilisateur";

    if (user != null) {
        try {
            if (user.getNom() != null && !user.getNom().trim().isEmpty()) {
                nomUtilisateur = user.getNom();
            }
        } catch (Exception ignored) {
        }
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>MicroBank Manager - Tableau de bord</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html,
        body {
            width: 100%;
            min-height: 100%;
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f7fb;
            color: #0d3558;
        }

        body {
            overflow-x: hidden;
        }

        /* =========================
           STRUCTURE PRINCIPALE
           ========================= */

        .app {
            display: flex;
            min-height: 100vh;
            width: 100%;
        }

        /* =========================
           SIDEBAR
           ========================= */

        .sidebar {
            width: 375px;
            min-width: 375px;
            min-height: 100vh;
            background: #0b3154;
            color: white;
            display: flex;
            flex-direction: column;
            position: fixed;
            left: 0;
            top: 0;
            bottom: 0;
            z-index: 100;
        }

        /* LOGO */

        .brand {
            height: 130px;
            padding: 0 28px;
            display: flex;
            align-items: center;
            gap: 17px;
            border-bottom: 1px solid rgba(255,255,255,0.12);
        }

        .brand-logo {
            width: 58px;
            height: 58px;
            min-width: 58px;
            background: white;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 3px 10px rgba(0,0,0,0.12);
        }

        .brand-logo svg {
            width: 39px;
            height: 39px;
        }

        .brand-name {
            font-size: 28px;
            font-weight: 700;
            color: white;
            white-space: nowrap;
            letter-spacing: -0.5px;
        }

        /* MENU */

        .menu {
            padding: 22px 8px;
        }

        .menu a {
            height: 76px;
            margin: 0 0 8px 0;
            padding: 0 38px;
            display: flex;
            align-items: center;
            gap: 27px;
            color: #ffffff;
            text-decoration: none;
            font-size: 23px;
            font-weight: 500;
            border-radius: 0;
            transition: 0.2s ease;
        }

        .menu a:hover {
            background: rgba(255,255,255,0.08);
        }

        .menu a.active {
            background: #2478b9;
            border-left: 4px solid #1689e8;
            font-weight: 700;
        }

        .menu-icon {
            width: 28px;
            min-width: 28px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .menu-icon svg {
            width: 23px;
            height: 23px;
            stroke: white;
        }

        /* =========================
           CONTENU
           ========================= */

        .main {
            margin-left: 375px;
            width: calc(100% - 375px);
            min-height: 100vh;
        }

        /* =========================
           HEADER
           ========================= */

        .topbar {
            height: 130px;
            background: white;
            border-bottom: 1px solid #dce4ec;
            display: flex;
            align-items: center;
            justify-content: flex-end;
            padding: 0 40px;
            gap: 28px;
        }

        .user-area {
            display: flex;
            align-items: center;
            gap: 18px;
        }

        .user-avatar {
            width: 58px;
            height: 58px;
            border-radius: 50%;
            background: #edf4fb;
            color: #1672b4;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 25px;
            font-weight: 700;
        }

        .user-name {
            font-size: 23px;
            color: #173b5d;
            white-space: nowrap;
        }

        .logout {
            height: 62px;
            padding: 0 30px;
            background: white;
            color: #df303b;
            border: 1.5px solid #df303b;
            border-radius: 10px;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            font-weight: 600;
            transition: 0.2s ease;
        }

        .logout:hover {
            background: #df303b;
            color: white;
        }

        /* =========================
           PAGE
           ========================= */

        .content {
            padding: 48px 48px 55px 48px;
        }

        .page-title {
            font-size: 43px;
            line-height: 1.1;
            color: #0d3558;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .page-subtitle {
            font-size: 22px;
            color: #6f8aa3;
            margin-bottom: 40px;
        }

        /* =========================
           STATISTIQUES
           ========================= */

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 25px;
            width: 100%;
        }

        .stat-card {
            min-height: 285px;
            background: white;
            border-radius: 17px;
            padding: 32px 38px;
            position: relative;
            border-top: 1px solid #edf1f5;
            border-right: 1px solid #edf1f5;
            border-bottom: 1px solid #edf1f5;
            box-shadow: 0 5px 18px rgba(13,53,88,0.07);
            overflow: hidden;
        }

        .stat-card.clients {
            border-left: 5px solid #3478e5;
        }

        .stat-card.comptes {
            border-left: 5px solid #13a653;
        }

        .stat-card.operations {
            border-left: 5px solid #ed9200;
        }

        .stat-card.solde {
            border-left: 5px solid #7c3fe8;
        }

        .stat-icon {
            width: 74px;
            height: 74px;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 31px;
            font-weight: 500;
            position: absolute;
            top: 34px;
            right: 34px;
        }

        .clients .stat-icon {
            background: #eaf2ff;
            color: #2e73dc;
        }

        .comptes .stat-icon {
            background: #e5f7ef;
            color: #0da251;
        }

        .operations .stat-icon {
            background: #fff1dc;
            color: #e88b00;
        }

        .solde .stat-icon {
            background: #f0e7ff;
            color: #7639dc;
        }

        .stat-label {
            font-size: 20px;
            color: #6e8aa2;
            font-weight: 500;
            letter-spacing: 0.4px;
            padding-right: 75px;
            min-height: 48px;
            line-height: 1.25;
        }

        .stat-value {
            position: absolute;
            left: 38px;
            bottom: 65px;
            font-size: 40px;
            line-height: 1;
            font-weight: 700;
            color: #0d3558;
            white-space: nowrap;
        }

        .stat-card.solde .stat-value {
            font-size: 28px;
            max-width: calc(100% - 50px);
            overflow: hidden;
            text-overflow: ellipsis;
        }

        /* =========================
           ACCÈS RAPIDES
           ========================= */

        .quick-title {
            margin-top: 46px;
            margin-bottom: 24px;
            font-size: 28px;
            font-weight: 700;
            color: #0d3558;
        }

        .quick-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 25px;
        }

        .quick-card {
            min-height: 145px;
            background: white;
            border: 1px solid #e1e8ef;
            border-radius: 16px;
            box-shadow: 0 5px 16px rgba(13,53,88,0.06);
            text-decoration: none;
            padding: 28px 30px;
            display: flex;
            align-items: center;
            gap: 24px;
            transition: 0.2s ease;
        }

        .quick-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 9px 22px rgba(13,53,88,0.10);
        }

        .quick-icon {
            width: 64px;
            height: 64px;
            min-width: 64px;
            border-radius: 13px;
            background: #edf5fc;
            color: #1673b7;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 29px;
            font-weight: 600;
        }

        .quick-content h3 {
            color: #0d3558;
            font-size: 21px;
            margin-bottom: 9px;
        }

        .quick-content p {
            color: #7890a6;
            font-size: 18px;
            line-height: 1.4;
        }

        /* =========================
           RESPONSIVE
           ========================= */

        @media (max-width: 1500px) {

            .sidebar {
                width: 335px;
                min-width: 335px;
            }

            .main {
                margin-left: 335px;
                width: calc(100% - 335px);
            }

            .brand-name {
                font-size: 25px;
            }

            .menu a {
                font-size: 20px;
            }

            .content {
                padding: 42px 40px;
            }

            .page-title {
                font-size: 39px;
            }

            .stat-card {
                padding: 30px;
            }

            .stat-value {
                left: 30px;
            }

            .stat-card.solde .stat-value {
                font-size: 24px;
            }
        }

        @media (max-width: 1150px) {

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .quick-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 800px) {

            .sidebar {
                width: 250px;
                min-width: 250px;
            }

            .main {
                margin-left: 250px;
                width: calc(100% - 250px);
            }

            .brand {
                padding: 0 15px;
                gap: 10px;
            }

            .brand-logo {
                width: 45px;
                height: 45px;
                min-width: 45px;
            }

            .brand-logo svg {
                width: 30px;
                height: 30px;
            }

            .brand-name {
                font-size: 18px;
            }

            .menu a {
                padding: 0 20px;
                font-size: 17px;
                gap: 15px;
            }

            .content {
                padding: 30px 22px;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .topbar {
                padding: 0 20px;
            }

            .user-name {
                font-size: 17px;
            }

            .logout {
                padding: 0 18px;
                font-size: 16px;
            }
        }

    </style>

</head>

<body>

<div class="app">

    <!-- =========================
         SIDEBAR
         ========================= -->

    <aside class="sidebar">

        <div class="brand">

            <!-- LOGO BANQUE -->
            <div class="brand-logo">

                <svg viewBox="0 0 64 64"
                     fill="none"
                     xmlns="http://www.w3.org/2000/svg">

                    <!-- Toit -->
                    <path d="M8 25L32 10L56 25"
                          stroke="#0D3558"
                          stroke-width="4"
                          stroke-linecap="round"
                          stroke-linejoin="round"/>

                    <!-- Ligne sous le toit -->
                    <path d="M6 27H58"
                          stroke="#0D3558"
                          stroke-width="4"
                          stroke-linecap="round"/>

                    <!-- Colonnes -->
                    <path d="M14 30V49"
                          stroke="#1673B7"
                          stroke-width="5"
                          stroke-linecap="round"/>

                    <path d="M25 30V49"
                          stroke="#1673B7"
                          stroke-width="5"
                          stroke-linecap="round"/>

                    <path d="M39 30V49"
                          stroke="#1673B7"
                          stroke-width="5"
                          stroke-linecap="round"/>

                    <path d="M50 30V49"
                          stroke="#1673B7"
                          stroke-width="5"
                          stroke-linecap="round"/>

                    <!-- Base -->
                    <path d="M8 52H56"
                          stroke="#0D3558"
                          stroke-width="5"
                          stroke-linecap="round"/>

                </svg>

            </div>

            <div class="brand-name">
                MicroBank Manager
            </div>

        </div>


        <!-- MENU -->

        <nav class="menu">

            <a href="<%= request.getContextPath() %>/dashboard"
               class="active">

                <span class="menu-icon">
                    <svg viewBox="0 0 24 24"
                         fill="none"
                         stroke-width="2">

                        <rect x="5" y="5"
                              width="14"
                              height="14"
                              rx="1"/>

                        <path d="M9 9H15V15H9Z"/>

                    </svg>
                </span>

                <span>Tableau de bord</span>

            </a>


            <a href="<%= request.getContextPath() %>/clients">

                <span class="menu-icon">

                    <svg viewBox="0 0 24 24"
                         fill="none"
                         stroke-width="1.8">

                        <circle cx="12"
                                cy="7"
                                r="3"/>

                        <path d="M6 20C6.5 15.8 8.5 13.5 12 13.5C15.5 13.5 17.5 15.8 18 20"/>

                    </svg>

                </span>

                <span>Clients</span>

            </a>


            <a href="<%= request.getContextPath() %>/comptes">

                <span class="menu-icon">

                    <svg viewBox="0 0 24 24"
                         fill="none"
                         stroke-width="1.8">

                        <rect x="5"
                              y="5"
                              width="14"
                              height="14"/>

                        <path d="M8 9H16"/>
                        <path d="M8 12H16"/>
                        <path d="M8 15H16"/>

                    </svg>

                </span>

                <span>Comptes</span>

            </a>


            <a href="<%= request.getContextPath() %>/operations">

                <span class="menu-icon">

                    <svg viewBox="0 0 24 24"
                         fill="none"
                         stroke-width="2">

                        <path d="M4 8H20"/>
                        <path d="M16 5L20 8L16 11"/>

                        <path d="M20 16H4"/>
                        <path d="M8 13L4 16L8 19"/>

                    </svg>

                </span>

                <span>Opérations</span>

            </a>

        </nav>

    </aside>


    <!-- =========================
         CONTENU PRINCIPAL
         ========================= -->

    <main class="main">


        <!-- HEADER -->

        <header class="topbar">

            <div class="user-area">

                <div class="user-avatar">
                    <%= nomUtilisateur.substring(0,1).toUpperCase() %>
                </div>

                <div class="user-name">
                    <%= nomUtilisateur %>
                </div>

            </div>


            <a class="logout"
               href="<%= request.getContextPath() %>/logout">

                Déconnexion

            </a>

        </header>


        <!-- CONTENU -->

        <section class="content">


            <h1 class="page-title">
                Tableau de bord
            </h1>

            <p class="page-subtitle">
                Vue d'ensemble de votre activité bancaire
            </p>


            <!-- =========================
                 STATISTIQUES
                 ========================= -->

            <div class="stats-grid">


                <!-- CLIENTS -->

                <div class="stat-card clients">

                    <div class="stat-icon">
                        C
                    </div>

                    <div class="stat-label">
                        CLIENTS
                    </div>

                    <div class="stat-value">
                        <%= totalClients %>
                    </div>

                </div>


                <!-- COMPTES -->

                <div class="stat-card comptes">

                    <div class="stat-icon">
                        A
                    </div>

                    <div class="stat-label">
                        COMPTES
                    </div>

                    <div class="stat-value">
                        <%= totalComptes %>
                    </div>

                </div>


                <!-- OPERATIONS -->

                <div class="stat-card operations">

                    <div class="stat-icon">
                        O
                    </div>

                    <div class="stat-label">
                        OPÉRATIONS DU JOUR
                    </div>

                    <div class="stat-value">
                        <%= operationsJour %>
                    </div>

                </div>


                <!-- SOLDE -->

                <div class="stat-card solde">

                    <div class="stat-icon">
                        S
                    </div>

                    <div class="stat-label">
                        SOLDE TOTAL
                    </div>

                    <div class="stat-value"
                         title="<%= soldeTotal %> FCFA">

                        <%= soldeTotal %> FCFA

                    </div>

                </div>

            </div>


            <!-- =========================
                 ACCÈS RAPIDES
                 ========================= -->

            <h2 class="quick-title">
                Accès rapides
            </h2>


            <div class="quick-grid">


                <!-- CLIENTS -->

                <a class="quick-card"
                   href="<%= request.getContextPath() %>/clients">

                    <div class="quick-icon">
                        C
                    </div>

                    <div class="quick-content">

                        <h3>
                            Gestion des clients
                        </h3>

                        <p>
                            Ajouter, modifier, rechercher et gérer les clients.
                        </p>

                    </div>

                </a>


                <!-- COMPTES -->

                <a class="quick-card"
                   href="<%= request.getContextPath() %>/comptes">

                    <div class="quick-icon">
                        A
                    </div>

                    <div class="quick-content">

                        <h3>
                            Gestion des comptes
                        </h3>

                        <p>
                            Consulter et gérer les comptes bancaires.
                        </p>

                    </div>

                </a>


                <!-- OPERATIONS -->

                <a class="quick-card"
                   href="<%= request.getContextPath() %>/operations">

                    <div class="quick-icon">
                        O
                    </div>

                    <div class="quick-content">

                        <h3>
                            Opérations bancaires
                        </h3>

                        <p>
                            Gérer les dépôts, retraits et virements.
                        </p>

                    </div>

                </a>


            </div>

        </section>

    </main>

</div>

</body>
</html>
<style>
/* =========================================================
   MICRO BANK MANAGER - MISE EN PAGE PROFESSIONNELLE
   ========================================================= */

/* ---------- STRUCTURE GENERALE ---------- */

body {
    margin: 0;
    padding: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: #f4f7fb;
    color: #12395f;
    overflow-x: hidden;
}

/* ---------- SIDEBAR ---------- */

.sidebar,
.side-nav,
nav.sidebar {
    width: 375px !important;
    min-width: 375px !important;
    max-width: 375px !important;
    box-sizing: border-box;
}

.sidebar {
    background: #0d3458 !important;
}

/* Logo + nom */

.sidebar-header {
    height: 130px !important;
    padding: 0 24px !important;
    display: flex !important;
    align-items: center !important;
    gap: 16px !important;
    box-sizing: border-box;
}

.sidebar-header img,
.logo-icon {
    width: 58px !important;
    height: 58px !important;
    min-width: 58px !important;
    object-fit: contain !important;
}

.sidebar-header .logo,
.sidebar-header h1,
.sidebar-header .brand {
    font-size: 28px !important;
    font-weight: 700 !important;
    white-space: nowrap !important;
}

/* ---------- MENU ---------- */

.sidebar-menu {
    padding: 20px 8px !important;
}

.sidebar-menu a,
.sidebar nav a,
.nav-link {
    min-height: 70px !important;
    margin: 8px 0 !important;
    padding: 0 38px !important;
    border-radius: 8px !important;
    display: flex !important;
    align-items: center !important;
    gap: 25px !important;
    box-sizing: border-box;
    font-size: 20px !important;
}

.sidebar-menu a.active,
.sidebar nav a.active,
.nav-link.active {
    background: #237bbd !important;
    color: white !important;
}

/* ---------- CONTENU PRINCIPAL ---------- */

.main-content,
.content,
.page-content {
    margin-left: 375px !important;
    width: calc(100% - 375px) !important;
    box-sizing: border-box !important;
    background: #f4f7fb !important;
    min-height: 100vh;
}

/* ---------- HEADER ---------- */

.topbar,
.header,
.navbar {
    height: 130px !important;
    padding: 0 55px !important;
    background: #ffffff !important;
    border-bottom: 1px solid #e4e9ef !important;
    box-sizing: border-box;
}

/* =========================================================
   DASHBOARD FINAL - RENDU MICRO BANK MANAGER
   ========================================================= */

html,
body {
    margin: 0 !important;
    padding: 0 !important;
    width: 100% !important;
    min-height: 100% !important;
    overflow-x: hidden !important;
}

/* ---------- STRUCTURE PRINCIPALE ---------- */

.sidebar {
    width: 26vw !important;
    min-width: 420px !important;
    max-width: 460px !important;
}

.main {
    margin-left: 26vw !important;
    width: calc(74vw) !important;
    min-width: 0 !important;
    box-sizing: border-box !important;
}

/* ---------- CONTENU ---------- */

.content {
    padding: 28px 18px 50px 18px !important;
    width: 100% !important;
    max-width: none !important;
    box-sizing: border-box !important;
}

/* ---------- TITRE ---------- */

.page-title {
    font-size: 38px !important;
    line-height: 1.15 !important;
    color: #0d3558 !important;
    font-weight: 700 !important;
    margin: 0 0 10px 0 !important;
}

.page-subtitle {
    font-size: 19px !important;
    color: #7188a0 !important;
    margin-bottom: 28px !important;
}

/* ---------- CARTES STATISTIQUES ---------- */

.stats-grid,
.statistics,
.stat-cards {
    display: grid !important;
    grid-template-columns: repeat(4, minmax(0, 1fr)) !important;
    gap: 34px !important;
    width: 100% !important;
    margin: 0 !important;
    padding: 0 !important;
    box-sizing: border-box !important;
}

/* ---------- CARTE ---------- */

.stat-card {
    width: 100% !important;
    min-width: 0 !important;
    height: 265px !important;
    min-height: 265px !important;
    padding: 32px 38px !important;
    box-sizing: border-box !important;

    background: #ffffff !important;
    border-radius: 17px !important;

    border-top: 1px solid #edf1f5 !important;
    border-right: 1px solid #edf1f5 !important;
    border-bottom: 1px solid #edf1f5 !important;

    box-shadow: 0 5px 18px rgba(13,53,88,0.07) !important;

    position: relative !important;
    overflow: hidden !important;
}

/* ---------- BORDURES ---------- */

.stat-card:nth-child(1) {
    border-left: 5px solid #3478e5 !important;
}

.stat-card:nth-child(2) {
    border-left: 5px solid #13a653 !important;
}

.stat-card:nth-child(3) {
    border-left: 5px solid #ed9200 !important;
}

.stat-card:nth-child(4) {
    border-left: 5px solid #7c3fe8 !important;
}

/* ---------- ICONES ---------- */

.stat-icon {
    width: 76px !important;
    height: 76px !important;
    border-radius: 15px !important;

    display: flex !important;
    align-items: center !important;
    justify-content: center !important;

    font-size: 31px !important;
    font-weight: 500 !important;

    position: absolute !important;
    top: 34px !important;
    right: 34px !important;
}

.clients .stat-icon {
    background: #eaf2ff !important;
    color: #2e73dc !important;
}

.comptes .stat-icon {
    background: #e5f7ef !important;
    color: #0da251 !important;
}

.operations .stat-icon {
    background: #fff1dc !important;
    color: #e88b00 !important;
}

.solde .stat-icon {
    background: #f0e7ff !important;
    color: #7639dc !important;
}

/* ---------- LABEL ---------- */

.stat-label {
    font-size: 19px !important;
    line-height: 1.25 !important;
    font-weight: 500 !important;
    color: #71869d !important;

    letter-spacing: 0.4px !important;

    padding-right: 82px !important;

    min-height: 50px !important;
    max-width: 100% !important;

    overflow: hidden !important;
}

/* ---------- VALEUR ---------- */

.stat-value {
    position: absolute !important;

    left: 38px !important;
    right: 25px !important;
    bottom: 43px !important;

    display: block !important;

    margin: 0 !important;

    font-size: 40px !important;
    line-height: 1 !important;
    font-weight: 700 !important;

    color: #0d3558 !important;

    white-space: nowrap !important;
    overflow: hidden !important;
    text-overflow: ellipsis !important;
}

.stat-card.solde .stat-value {
    font-size: 25px !important;
    max-width: calc(100% - 45px) !important;
}

/* ---------- ACCÈS RAPIDES ---------- */

.quick-title {
    margin-top: 60px !important;
    margin-bottom: 26px !important;

    font-size: 31px !important;
    font-weight: 700 !important;

    color: #0d3558 !important;
}

.quick-grid,
.quick-actions,
.actions-grid {
    display: grid !important;
    grid-template-columns: repeat(3, minmax(0, 1fr)) !important;

    gap: 35px !important;

    width: 100% !important;
    margin: 0 !important;
    padding: 0 !important;

    box-sizing: border-box !important;
}

.quick-card,
.action-card {
    width: 100% !important;
    min-width: 0 !important;

    min-height: 290px !important;
    height: 290px !important;

    padding: 42px 36px !important;

    box-sizing: border-box !important;

    background: #ffffff !important;

    border: 1px solid #e1e8ef !important;
    border-radius: 17px !important;

    box-shadow: 0 5px 16px rgba(13,53,88,0.06) !important;

    display: flex !important;
    align-items: center !important;

    gap: 30px !important;

    text-decoration: none !important;

    overflow: hidden !important;
}

.quick-card:hover,
.action-card:hover {
    transform: translateY(-2px) !important;
    box-shadow: 0 9px 22px rgba(13,53,88,0.10) !important;
}

/* ---------- ICONE ACCÈS RAPIDES ---------- */

.quick-icon {
    width: 86px !important;
    height: 86px !important;
    min-width: 86px !important;

    border-radius: 15px !important;

    background: #edf5fc !important;
    color: #1673b7 !important;

    display: flex !important;
    align-items: center !important;
    justify-content: center !important;

    font-size: 31px !important;
    font-weight: 600 !important;
}

/* ---------- TEXTE ACCÈS RAPIDES ---------- */

.quick-content {
    min-width: 0 !important;
    flex: 1 !important;
}

.quick-content h3 {
    color: #0d3558 !important;

    font-size: 25px !important;
    line-height: 1.3 !important;

    margin: 0 0 12px 0 !important;
}

.quick-content p {
    color: #7890a6 !important;

    font-size: 20px !important;
    line-height: 1.45 !important;

    margin: 0 !important;
}

/* =========================================================
   RESPONSIVE
   ========================================================= */

@media (max-width: 1500px) {

    .sidebar {
        width: 300px !important;
        min-width: 300px !important;
        max-width: 300px !important;
    }

    .main {
        margin-left: 300px !important;
        width: calc(100% - 300px) !important;
    }

    .stats-grid,
    .statistics,
    .stat-cards {
        grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
    }

    .quick-grid,
    .quick-actions,
    .actions-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr)) !important;
    }
}

@media (max-width: 1000px) {

    .sidebar {
        width: 240px !important;
        min-width: 240px !important;
        max-width: 240px !important;
    }

    .main {
        margin-left: 240px !important;
        width: calc(100% - 240px) !important;
    }

    .stats-grid,
    .statistics,
    .stat-cards,
    .quick-grid,
    .quick-actions,
    .actions-grid {
        grid-template-columns: 1fr !important;
    }
}
</style>>


