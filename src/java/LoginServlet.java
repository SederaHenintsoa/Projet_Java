import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Connexion Oracle (à adapter selon votre config)
    private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String DB_USER = "system";
    private static final String DB_PASS = "sedera27";

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String username = req.getParameter("user_name");
        String userpass = req.getParameter("user_pass");

        if (username == null || userpass == null || username.isEmpty() || userpass.isEmpty()) {
            req.setAttribute("errorMessage", "Veuillez saisir un nom d'utilisateur et un mot de passe.");
//            RequestDispatcher rd = req.getRequestDispatcher("MenuPage/login.jsp");
//            rd.forward(req, res);
              res.sendRedirect("MenuPage/login.jsp?Formulaire incomplet");
            return;
        }

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
        } catch (ClassNotFoundException e) {
            throw new ServletException("Driver Oracle introuvable", e);
        }

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
            String sql = "SELECT user_id, user_pass FROM clients WHERE user_name = ?";
            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, username);
                try (ResultSet rs = stmt.executeQuery()) {
                    if (rs.next()) {
                        String storedHash = rs.getString("user_pass");
                        String userId = rs.getString("user_id");
                        
                        if (BCrypt.checkpw(userpass, storedHash)) {
                            // Authentification réussie
                            HttpSession session = req.getSession();
                            session.setAttribute("user_id", userId);
                            session.setAttribute("user_name", username);
                            System.out.println("Hash stocké : " + storedHash);
                            res.sendRedirect("MenuPage/Content_Menu.jsp?login=Effectuer");
                        } else {
                            // Mot de passe incorrect
                            req.setAttribute("errorMessage", "Mot de passe invalide !");
                            res.sendRedirect("MenuPage/login.jsp?Mot de passe incorrecte");
//                            RequestDispatcher rd = req.getRequestDispatcher("MenuPage/login.jsp");
//                            rd.forward(req, res);
                            HttpSession session = req.getSession();
                            String erreur = "Nom incorrecte";
                            session.setAttribute("Nom incorrecte",erreur);
                        }
                    } else {
                        // Utilisateur non trouvé
                        req.setAttribute("errorMessage", "Nom d'utilisateur inconnu !");
                        res.sendRedirect("MenuPage/login.jsp?Nom introuvable");
//                        RequestDispatcher rd = req.getRequestDispatcher("MenuPage/login.jsp");
//                        rd.forward(req, res);
                    }
                }
            }
        } catch (SQLException e) {
            throw new ServletException("Erreur base de données", e);
        }
    }
}
