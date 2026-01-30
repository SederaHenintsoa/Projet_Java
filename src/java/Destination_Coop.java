import java.io.IOException;
import java.io.PrintWriter;
import static java.lang.System.out;
import java.sql.Connection;
import java.sql.Statement;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DestinationInsert")
public class Destination_Coop extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
            Connection  conn = null;
            Statement stmt = null;
        try{
            conn = DBConnection.connexion();
            String sql = "INSERT INTO cooperative(point_ville, destination) VALUES('Antsriabe','Antananarivo')";
            String sql1 = "INSERT INTO cooperative(point_ville, destination) VALUES('Antsriabe','Tamatave')";
            String sql2 = "INSERT INTO cooperative(point_ville, destination) VALUES('Antsirabe','Fianarantsoa')";
            String sql3 = "INSERT INTO cooperative(point_ville, destination) VALUES('Antananarivo','Antsirabe')";
            String sql4 = "INSERT INTO cooperative(point_ville, destination) VALUES('Antananarivo','Tamatave')";
            String sql5 = "INSERT INTO cooperative(point_ville, destination) VALUES('Antananarivo','Fianarantsoa')";
            String sql6 = "INSERT INTO cooperative(point_ville, destination) VALUES('Tamatave','Antsirabe')";
            String sql7 = "INSERT INTO cooperative(point_ville, destination) VALUES('Tamatave','Antananrivo')";
            String sql8 = "INSERT INTO cooperative(point_ville, destination) VALUES('Tamatave','Antsiranana')";
            String sql9 = "INSERT INTO cooperative(point_ville, destination) VALUES('Majunga','Antananarivo')";
            String sql10 = "INSERT INTO cooperative(point_ville, destination) VALUES('Majunga','Antsirabe')";
//            
//            
//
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
        }}catch(Exception e){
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
