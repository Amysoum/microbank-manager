<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion - MicroBank Manager</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <style>
        html, body { height: 100%; margin: 0; }
        .login-split { display: flex; min-height: 100vh; }
        .login-brand-panel {
            flex: 1.1;
            background: linear-gradient(160deg, var(--mb-navy) 0%, var(--mb-navy-light) 100%);
            color: #fff;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 4rem 3.5rem;
            position: relative;
            overflow: hidden;
        }
        .login-brand-panel .brand-row {
            display: flex; align-items: center; gap: 0.7rem;
            font-weight: 800; font-size: 1.4rem; margin-bottom: 3rem;
        }
        .login-brand-panel .brand-row .brand-icon {
            width: 40px; height: 40px; background: var(--mb-emerald);
            border-radius: 10px; display: flex; align-items: center; justify-content: center;
            font-size: 1.3rem;
        }
        .login-brand-panel h1 { font-weight: 800; font-size: 2rem; max-width: 420px; line-height: 1.25; }
        .login-brand-panel p { color: rgba(255,255,255,0.65); font-size: 1rem; max-width: 400px; margin-top: 0.75rem; }
        .login-illustration { margin-top: 2.5rem; max-width: 420px; }
        .login-form-panel {
            flex: 1;
            background: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 3rem;
        }
        .login-form-box { width: 100%; max-width: 380px; }
        .login-form-box h3 { font-weight: 800; color: var(--mb-navy); margin-bottom: 0.25rem; }
        .login-form-box .subtitle { color: var(--mb-text-muted); font-size: 0.9rem; margin-bottom: 2rem; }
        @media (max-width: 900px) {
            .login-brand-panel { display: none; }
        }
    </style>
</head>
<body>

<div class="login-split">

    <div class="login-brand-panel">
        <div class="brand-row">
            <span class="brand-icon"><i class="bi bi-bank2"></i></span> MicroBank Manager
        </div>
        <h1>La gestion de votre institution de microfinance, simplifiee.</h1>
        <p>Clients, comptes, operations et relevés : tout au meme endroit, pour vos agents et administrateurs.</p>

        <div class="login-illustration">
            <svg viewBox="0 0 420 340" xmlns="http://www.w3.org/2000/svg">
                <ellipse cx="210" cy="300" rx="160" ry="18" fill="rgba(255,255,255,0.06)"/>
                <!-- carte bancaire -->
                <rect x="70" y="120" width="220" height="130" rx="16" fill="#0e9f8e"/>
                <rect x="70" y="120" width="220" height="34" rx="16" fill="#0c8a7b"/>
                <circle cx="250" cy="205" r="26" fill="rgba(255,255,255,0.25)"/>
                <circle cx="270" cy="205" r="26" fill="rgba(255,255,255,0.15)"/>
                <rect x="95" y="200" width="60" height="8" rx="4" fill="rgba(255,255,255,0.85)"/>
                <rect x="95" y="220" width="90" height="6" rx="3" fill="rgba(255,255,255,0.55)"/>
                <!-- piece qui vole -->
                <circle cx="330" cy="90" r="28" fill="#ffd166"/>
                <circle cx="330" cy="90" r="28" fill="none" stroke="#e0a521" stroke-width="3"/>
                <text x="330" y="98" font-size="24" text-anchor="middle" fill="#a3730a" font-family="Arial" font-weight="bold">$</text>
                <circle cx="90" cy="70" r="16" fill="#ffd166" opacity="0.85"/>
                <text x="90" y="76" font-size="14" text-anchor="middle" fill="#a3730a" font-family="Arial" font-weight="bold">$</text>
                <!-- graphique croissance -->
                <polyline points="140,260 175,235 205,250 240,205 275,220 310,175"
                          fill="none" stroke="#7dd9cc" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/>
                <circle cx="310" cy="175" r="6" fill="#7dd9cc"/>
                <!-- bouclier securite -->
                <path d="M355 220 L375 228 L375 250 Q375 268 355 278 Q335 268 335 250 L335 228 Z" fill="#12305c" stroke="#7dd9cc" stroke-width="2"/>
                <path d="M347 250 L353 257 L365 240" fill="none" stroke="#7dd9cc" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
        </div>
    </div>

    <div class="login-form-panel">
        <div class="login-form-box">
            <h3>Connexion</h3>
            <p class="subtitle">Accedez a votre espace agent</p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="mb-alert mb-alert-danger mb-3">
                    <i class="bi bi-exclamation-triangle-fill"></i><%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form method="post" action="${pageContext.request.contextPath}/login">
                <div class="mb-3">
                    <label class="mb-form-label">Identifiant</label>
                    <input type="text" class="form-control mb-form-control" name="login"
                           value="<%= request.getAttribute("login") != null ? request.getAttribute("login") : "" %>"
                           required autofocus>
                </div>
                <div class="mb-4">
                    <label class="mb-form-label">Mot de passe</label>
                    <input type="password" class="form-control mb-form-control" name="motDePasse" required>
                </div>
                <button type="submit" class="mb-btn mb-btn-primary w-100 justify-content-center">
                    <i class="bi bi-box-arrow-in-right"></i> Se connecter
                </button>
            </form>

            <div class="text-center mt-4">
                <small class="text-muted">Compte de test : admin / password123</small>
            </div>
        </div>
    </div>

</div>

</body>
</html>
