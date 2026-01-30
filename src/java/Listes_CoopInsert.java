import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Listes_CoopInsert")
public class Listes_CoopInsert extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
          PrintWriter out = response.getWriter();
            Connection  conn = null;
            Statement stmt = null;
        try{
            conn = DBConnection.connexion();
            String sql = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Soatrans','Soatrans@gamail.com')";
            String sql1 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Sotrate','Sotrate@mgmail.com')";
            String sql2 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Sonatra','Sonatra@gmail.com')";
            String sql3 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Santatra','Santatra@gmail.com')";
            String sql4 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Cotisse','Cotisse@gmail.com')";
            String sql5 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Cotram','Cotram@gmail.com')";
            String sql6 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Besady','Besady@gmail.com')";
            String sql7 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Cotrans','Cotrans@gmail.com')";
            String sql8 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('AnjaraTrans','AnjaraTrans@gmail.com')";
            String sql9 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Kaiamba','Kaiamba@gmail.com')";
            String sql10 = "INSERT INTO listes_cooperative(Cooperative, email) VALUES('Betrans','BeTrans@gmail.com')";
            
            

            stmt = conn.createStatement();
            stmt.executeUpdate(sql);
            stmt.executeUpdate(sql1);
            stmt.executeUpdate(sql2);
            stmt.executeUpdate(sql3);
            stmt.executeUpdate(sql4);
            stmt.executeUpdate(sql5);
            stmt.executeUpdate(sql6);
            stmt.executeUpdate(sql7);
            stmt.executeUpdate(sql8);
            stmt.executeUpdate(sql9);
            stmt.executeUpdate(sql10);
            
            
            int rowsInserted = stmt.executeUpdate(sql2);
            if(rowsInserted > 0){
                out.println("insertion reussie!!");
            }
            
        }catch(Exception e){
            e.printStackTrace();
        } finally{
            try{
                if(stmt != null)
                    stmt.close();
                if(conn != null)
                    conn.close();
            }catch(SQLException e){
                e.printStackTrace();    
            }
        }
    }
}
