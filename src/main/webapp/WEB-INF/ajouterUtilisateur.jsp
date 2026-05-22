<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>UserHub - Nouveau Collaborateur</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<div class="main-content">
    <h1 class="title-xxl">User<span>Hub</span></h1>

    <div class="form-wrapper">
        <div class="card-header-vibrant">
            <h2>NOUVEAU PROFIL</h2>
            <p>Remplissez les champs pour agrandir l'annuaire</p>
        </div>
        
        <form action="add" method="post" class="mega-form">
            
            <div class="input-container">
                <input type="text" name="nom" placeholder="NOM DE FAMILLE" required>
            </div>

            <div class="input-container">
                <input type="text" name="prenom" placeholder="PRÉNOM" required>
            </div>

            <div class="input-container">
                <input type="text" name="login" placeholder="IDENTIFIANT / LOGIN" required>
            </div>

            <div class="input-container">
                <input type="password" name="password" placeholder="MOT DE PASSE" required>
            </div>

            <div class="action-zone">
                <button type="submit" class="btn-confirm">VALIDER ET ENREGISTRER</button>
                <a href="list" class="btn-back">ANNULER ET RETOURNER À LA LISTE</a>
            </div>
            
        </form>
    </div>
</div>

</body>
</html>