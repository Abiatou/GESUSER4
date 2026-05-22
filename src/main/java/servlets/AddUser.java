package servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import beans.Utilisateur;
import dao.UtilisateurDao;

/**
 * Servlet Sublimée pour l'ajout d'utilisateurs - Version 2026
 */
@WebServlet("/add")
public class AddUser extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UtilisateurDao dao = new UtilisateurDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Envoie vers le formulaire stylé
        request.getRequestDispatcher("/WEB-INF/ajouterUtilisateur.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Récupération avec nettoyage des espaces (trim)
        String nom = request.getParameter("nom") != null ? request.getParameter("nom").trim() : "";
        String prenom = request.getParameter("prenom") != null ? request.getParameter("prenom").trim() : "";
        String login = request.getParameter("login") != null ? request.getParameter("login").trim() : "";
        String password = request.getParameter("password");

        // Validation de sécurité XXL
        if (nom.isEmpty() || login.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("errorMessage", "Veuillez remplir tous les champs obligatoires.");
            request.getRequestDispatcher("/WEB-INF/ajouterUtilisateur.jsp").forward(request, response);
            return;
        }

        try {
            // Création de l'utilisateur
            Utilisateur nouvelUtilisateur = new Utilisateur();
            nouvelUtilisateur.setNom(nom.toUpperCase()); // Nom toujours en majuscules pour le style
            nouvelUtilisateur.setPrenom(prenom);
            nouvelUtilisateur.setLogin(login);
            nouvelUtilisateur.setPassword(password);

            // Action DAO
            dao.ajouter(nouvelUtilisateur);

            // Redirection vers la liste après succès
            response.sendRedirect("list");
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Erreur technique : Impossible d'ajouter l'utilisateur.");
            request.getRequestDispatcher("/WEB-INF/ajouterUtilisateur.jsp").forward(request, response);
        }
    }
}