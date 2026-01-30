import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/logout")
public class logout extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try{
            HttpSession sess = request.getSession(false);
            if(sess != null){
                sess.invalidate();
            }
            response.sendRedirect("MenuPage/login.jsp");
//            response.sendRedirect("Ca marche!");
        }catch(Exception e){
            
        }
    }
}
