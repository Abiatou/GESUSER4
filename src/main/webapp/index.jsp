<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UserHub - Administration</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

    <div class="main-wrapper">
        <header class="top-bar">
            <div class="logo">User<span>Hub</span></div>
        </header>

        <main class="hero-section">
            <div class="card">
                <h1>Tableau de Bord</h1>
                <p>Bienvenue sur votre plateforme de gestion centralisée. Gérez vos collaborateurs en toute simplicité.</p>
                
                <div class="action-area">
                    <a href="list" class="custom-btn">
                        <span>Consulter l'annuaire</span>
                        <i class="arrow-icon">→</i>
                    </a>
                </div>
            </div>
        </main>
        
        <footer class="footer">
            &copy; 2026 - Système de Gestion Interne
        </footer>
    </div>

</body>
</html>