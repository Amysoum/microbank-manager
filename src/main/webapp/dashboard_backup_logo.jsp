<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="sn.isi.microbank.model.User" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.math.BigDecimal" %>

<%
    User user = (User) request.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
        return;
    }

    long totalClients = request.getAttribute("totalClients") != null
            ? ((Number) request.getAttribute("totalClients")).longValue()
            : 0;

    long totalComptes = request.getAttribute("totalComptes") != null
            ? ((Number) request.getAttribute("totalComptes")).longValue()
            : 0;

    long operationsJour = request.getAttribute("operationsJour") != null
            ? ((Number) request.getAttribute("operationsJour")).longValue()
            : 0;

    BigDecimal solde = request.getAttribute("soldeTotal") != null
            ? (BigDecimal) request.getAttribute("soldeTotal")
            : BigDecimal.ZERO;

    /*
     * Format :
     * 2003100000.00
     * devient
     * 2 003 100 000.00
     */
    DecimalFormat df = new DecimalFormat("#,##0.00");
    String soldeTotal = df.format(solde).replace(",", " ");

    String prenom = user.getPrenom() != null ? user.getPrenom() : "";
    String nom = user.getNom() != null ? user.getNom() : "";

    String initiale = prenom.isEmpty()
            ? "U"
            : prenom.substring(0, 1).toUpperCase();
%>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>MicroBank Manager - Tableau de bord</title>

    <style>

        /* =====================================================
           RESET
        ===================================================== */

        * {
            box-sizing: border-box;
        }

        html,
        body {
            margin: 0;
            padding: 0;
            min-height: 100%;
        }

        body {
            font-family:
                Arial,
                Helvetica,
                sans-serif;

            background: #f4f7fb;

            color: #12395d;

            overflow-x: hidden;
        }


        /* =====================================================
           LAYOUT PRINCIPAL
        ===================================================== */

        .app {
            min-height: 100vh;
        }


        /* =====================================================
           SIDEBAR
        ===================================================== */

        .sidebar {
            position: fixed;

            left: 0;
            top: 0;
            bottom: 0;

            width: 300px;

            background: #0c3156;

            color: white;

            z-index: 1000;

            display: flex;

            flex-direction: column;
        }


        /* LOGO */

        .logo {
            height: 112px;

            display: flex;

            align-items: center;

            padding: 0 24px;

            border-bottom:
                1px solid
                rgba(255,255,255,0.10);
        }

        .logo h2 {
            margin: 0;

            color: #ffffff;

            font-size: 27px;

            font-weight: 700;

            letter-spacing: -0.5px;

            white-space: nowrap;
        }


        /* MENU */

        .menu {
            padding: 32px 12px;
        }

        .menu a {
            height: 62px;

            margin-bottom: 10px;

            padding: 0 22px;

            display: flex;

            align-items: center;

            gap: 18px;

            color: #ffffff;

            text-decoration: none;

            font-size: 18px;

            font-weight: 600;

            border-radius: 10px;

            transition:
                background 0.2s ease,
                transform 0.2s ease;
        }

        .menu a:hover {
            background: rgba(255,255,255,0.08);
        }

        .menu a.active {
            background: #247dbb;

            box-shadow:
                0 4px 12px
                rgba(0,0,0,0.10);
        }

        .menu-icon {
            width: 30px;

            min-width: 30px;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 21px;

            color: #ffffff;
        }


        /* =====================================================
           CONTENU PRINCIPAL
        ===================================================== */

        .main {
            margin-left: 300px;

            min-height: 100vh;

            width: calc(100% - 300px);
        }


        /* =====================================================
           TOPBAR
        ===================================================== */

        .topbar {
            height: 112px;

            background: #ffffff;

            border-bottom:
                1px solid #e5eaf0;

            display: flex;

            align-items: center;

            justify-content: flex-end;

            padding: 0 42px;

            gap: 18px;
        }


        /* AVATAR */

        .avatar {
            width: 58px;
            height: 58px;

            border-radius: 50%;

            background: #edf4fb;

            color: #1c6ea4;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 23px;

            font-weight: 700;
        }


        /* NOM UTILISATEUR */

        .username {
            color: #163d62;

            font-size: 22px;

            font-weight: 400;

            margin-right: 12px;

            white-space: nowrap;
        }


        /* BOUTON DECONNEXION */

        .logout {
            height: 56px;

            padding: 0 30px;

            display: inline-flex;

            align-items: center;

            justify-content: center;

            background: #ffffff;

            color: #df3345;

            border:
                1px solid #df3345;

            border-radius: 9px;

            text-decoration: none;

            font-size: 18px;

            font-weight: 600;

            transition: all 0.2s ease;
        }

        .logout:hover {
            background: #df3345;

            color: #ffffff;
        }


        /* =====================================================
           CONTENU
        ===================================================== */

        .content {
            padding: 55px 48px 60px;
        }


        /* TITRE */

        .page-title {
            margin-bottom: 38px;
        }

        .page-title h1 {
            margin: 0 0 10px;

            color: #12395d;

            font-size: 40px;

            font-weight: 700;

            letter-spacing: -0.7px;
        }

        .page-title p {
            margin: 0;

            color: #7890a8;

            font-size: 21px;

            font-weight: 400;
        }


        /* =====================================================
           CARTES STATISTIQUES
        ===================================================== */

        .stats {
            display: grid;

            grid-template-columns:
                repeat(4, minmax(0, 1fr));

            gap: 24px;

            margin-bottom: 42px;
        }

        .stat-card {
            position: relative;

            min-width: 0;

            height: 205px;

            padding: 34px 28px 28px;

            background: #ffffff;

            border:
                1px solid #e4eaf1;

            border-left-width: 4px;

            border-radius: 15px;

            box-shadow:
                0 5px 18px
                rgba(30,55,80,0.06);

            overflow: hidden;
        }


        /* COULEURS */

        .stat-card.clients {
            border-left-color: #2d73df;
        }

        .stat-card.comptes {
            border-left-color: #13a65a;
        }

        .stat-card.operations {
            border-left-color: #ed8a00;
        }

        .stat-card.solde {
            border-left-color: #7b3fe4;
        }


        /* LABEL */

        .stat-label {
            padding-right: 70px;

            color: #71859a;

            font-size: 17px;

            font-weight: 500;

            text-transform: uppercase;

            letter-spacing: 0.5px;

            line-height: 1.35;
        }


        /* ICON */

        .stat-icon {
            position: absolute;

            top: 32px;
            right: 28px;

            width: 56px;
            height: 56px;

            border-radius: 13px;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 25px;

            font-weight: 600;
        }

        .clients .stat-icon {
            background: #eaf2ff;
            color: #2d73df;
        }

        .comptes .stat-icon {
            background: #e7f7ef;
            color: #159957;
        }

        .operations .stat-icon {
            background: #fff2dd;
            color: #e58a00;
        }

        .solde .stat-icon {
            background: #f0e7ff;
            color: #7436d8;
        }


        /* VALEUR */

        .stat-value {
            position: absolute;

            left: 28px;

            bottom: 28px;

            right: 20px;

            color: #12395d;

            font-size: 38px;

            font-weight: 700;

            line-height: 1.1;

            white-space: nowrap;

            overflow: hidden;

            text-overflow: ellipsis;
        }


        /* SOLDE */

        .solde .stat-value {
            font-size: 25px;

            letter-spacing: -0.3px;
        }


        /* =====================================================
           ACCÈS RAPIDES
        ===================================================== */

        .quick-title {
            margin: 0 0 20px;

            color: #12395d;

            font-size: 27px;

            font-weight: 700;
        }


        .quick-actions {
            display: grid;

            grid-template-columns:
                repeat(3, minmax(0, 1fr));

            gap: 24px;
        }


        .quick-card {
            min-width: 0;

            min-height: 150px;

            padding: 28px 30px;

            background: #ffffff;

            border:
                1px solid #e1e8ef;

            border-radius: 14px;

            box-shadow:
                0 5px 18px
                rgba(30,55,80,0.06);

            text-decoration: none;

            display: flex;

            align-items: center;

            gap: 24px;

            transition:
                transform 0.2s ease,
                box-shadow 0.2s ease;
        }

        .quick-card:hover {
            transform: translateY(-2px);

            box-shadow:
                0 9px 24px
                rgba(30,55,80,0.10);
        }


        /* ICON QUICK */

        .quick-icon {
            width: 64px;
            height: 64px;

            min-width: 64px;

            border-radius: 12px;

            background: #edf4fb;

            color: #2376b1;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 25px;

            font-weight: 600;
        }


        /* TEXTE QUICK */

        .quick-content {
            min-width: 0;
        }

        .quick-content h3 {
            margin: 0 0 8px;

            color: #12395d;

            font-size: 20px;

            font-weight: 700;
        }

        .quick-content p {
            margin: 0;

            color: #8091a4;

            font-size: 16px;

            line-height: 1.45;
        }


        /* =====================================================
           RESPONSIVE
        ===================================================== */

        @media (max-width: 1250px) {

            .sidebar {
                width: 270px;
            }

            .main {
                margin-left: 270px;

                width: calc(100% - 270px);
            }

            .content {
                padding-left: 32px;
                padding-right: 32px;
            }

            .stats {
                gap: 18px;
            }

            .stat-card {
                padding-left: 23px;
                padding-right: 20px;
            }

            .stat-value {
                left: 23px;
            }

            .solde .stat-value {
                font-size: 21px;
            }
        }


        @media (max-width: 1050px) {

            .stats {
                grid-template-columns:
                    repeat(2, minmax(0, 1fr));
            }

            .quick-actions {
                grid-template-columns:
                    1fr;
            }

        }


        @media (max-width: 750px) {

            .sidebar {
                position: relative;

                width: 100%;

                height: auto;

                min-height: auto;
            }

            .logo {
                height: 75px;
            }

            .menu {
                padding: 15px;
            }

            .menu a {
                height: 52px;
            }

            .main {
                margin-left: 0;

                width: 100%;
            }

            .topbar {
                height: auto;

                min-height: 85px;

                padding: 15px 20px;

                flex-wrap: wrap;
            }

            .content {
                padding: 30px 20px;
            }

            .page-title h1 {
                font-size: 32px;
            }

            .stats {
                grid-template-columns: 1fr;
            }

            .stat-card {
                height: 190px;
            }

            .quick-card {
                min-height: 135px;
            }

            .username {
                font-size: 17px;
            }

            .logout {
                height: 48px;

                padding: 0 20px;

                font-size: 16px;
            }
        }

    </style>

</head>


<body>

<div class="app">


    <!-- =====================================================
         SIDEBAR
    ====================================================== -->

    <aside class="sidebar">

        <div class="logo">
            <h2>MicroBank Manager</h2>
        </div>


        <nav class="menu">

            <a href="<%= request.getContextPath() %>/dashboard"
               class="active">

                <span class="menu-icon">▣</span>

                <span>Tableau de bord</span>

            </a>


            <a href="<%= request.getContextPath() %>/clients">

                <span class="menu-icon">♙</span>

                <span>Clients</span>

            </a>


            <a href="<%= request.getContextPath() %>/accounts">

                <span class="menu-icon">▤</span>

                <span>Comptes</span>

            </a>


            <a href="<%= request.getContextPath() %>/operations">

                <span class="menu-icon">↔</span>

                <span>Opérations</span>

            </a>

        </nav>

    </aside>



    <!-- =====================================================
         CONTENU PRINCIPAL
    ====================================================== -->

    <main class="main">


        <!-- TOPBAR -->

        <header class="topbar">

            <div class="avatar">
                <%= initiale %>
            </div>

            <div class="username">
                <%= prenom %> <%= nom %>
            </div>

            <a class="logout"
               href="<%= request.getContextPath() %>/logout">

                Déconnexion

            </a>

        </header>



        <!-- CONTENU -->

        <section class="content">


            <!-- TITRE -->

            <div class="page-title">

                <h1>
                    Tableau de bord
                </h1>

                <p>
                    Vue d'ensemble de votre activité bancaire
                </p>

            </div>



            <!-- =================================================
                 STATISTIQUES
            ================================================== -->

            <div class="stats">


                <!-- CLIENTS -->

                <div class="stat-card clients">

                    <div class="stat-label">
                        Clients
                    </div>

                    <div class="stat-icon">
                        C
                    </div>

                    <div class="stat-value">
                        <%= totalClients %>
                    </div>

                </div>



                <!-- COMPTES -->

                <div class="stat-card comptes">

                    <div class="stat-label">
                        Comptes
                    </div>

                    <div class="stat-icon">
                        A
                    </div>

                    <div class="stat-value">
                        <%= totalComptes %>
                    </div>

                </div>



                <!-- OPERATIONS -->

                <div class="stat-card operations">

                    <div class="stat-label">
                        Opérations<br>
                        aujourd'hui
                    </div>

                    <div class="stat-icon">
                        O
                    </div>

                    <div class="stat-value">
                        <%= operationsJour %>
                    </div>

                </div>



                <!-- SOLDE -->

                <div class="stat-card solde">

                    <div class="stat-label">
                        Solde<br>
                        total
                    </div>

                    <div class="stat-icon">
                        S
                    </div>

                    <div class="stat-value">
                        <%= soldeTotal %> FCFA
                    </div>

                </div>


            </div>



            <!-- =================================================
                 ACCÈS RAPIDES
            ================================================== -->

            <h2 class="quick-title">
                Accès rapides
            </h2>


            <div class="quick-actions">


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
                   href="<%= request.getContextPath() %>/accounts">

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