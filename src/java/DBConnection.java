import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection{
    public static Connection connexion() throws ClassNotFoundException{
        Connection conn = null;
        try{
//            Class.forName("com.mysql.jdbc.Driver");
//            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/reservation","root", "");
             Class.forName("oracle.jdbc.driver.OracleDriver");
//            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/reservation","root","");
             conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","system","sedera27");
        
        }catch(SQLException e){
            e.printStackTrace();
        }
        return conn;
    } 
}
