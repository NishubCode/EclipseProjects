package in.sp.backend;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class Login extends HttpServlet {
    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String myemail = req.getParameter("email1");
        String mypass = req.getParameter("pass1");

        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();

        if ("nk0590467@gmail.com".equals(myemail) && "Nishu@124".equals(mypass)) {
            // Save user name in session
            HttpSession session = req.getSession();
            session.setAttribute("name_key", "Gunja Kumari");

            RequestDispatcher rd = req.getRequestDispatcher("profile.jsp");
            rd.forward(req, resp);
        } else {
            out.print("<h3 style='color:red;'>Email or password incorrect</h3>");
            RequestDispatcher rd = req.getRequestDispatcher("index.html");  // ✅ No leading slash
            if (rd != null) {
                rd.include(req, resp);
            } else {
                out.print("<p style='color:red;'>index.html not found!</p>");
            }
        }
    }
}
