import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import java.sql.DriverManager;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.annotation.WebServlet;
//import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/RegistreCoop")

public class RegistreCoop extends HttpServlet {
    private static final long servialVersionUID = 1L;
    @Override
    public void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException{

//        collectes des comptes clients
        String Coop = req.getParameter("Cooperative");
        String mail = req.getParameter("email");
        Connection conn = null; 
//        collectes end

    try{
//        Class.forName("com.mysql.jdbc.Driver");
//        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/reservation","root", "");    

        Class.forName("oracle.jdbc.driver.OracleDriver");
          
        conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
        
        String sql = "INSERT INTO listes_cooperative(Cooperative, email) VALUES(?,?)";
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, Coop);
        stmt.setString(2, mail);
        
        int rowsInserted = stmt.executeUpdate();
        if(rowsInserted > 0){
            res.getWriter().println("Ajout effectuer avec succès!");
            res.sendRedirect("PageAdmin/AddCoop.jsp?success=Done!");
        }
        stmt.close();
        conn.close();
    }catch(Exception e){
        e.printStackTrace();
        res.getWriter().println("Erreur");
    }
  }
}
