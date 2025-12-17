package Crud.com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

/**
 * Servlet implementation class AddEmp1
 */
@WebServlet("/AddEmp1")
public class AddEmp1 extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.print("<!DOCTYPE html>");
        out.print("<html>");
        out.print("<head>");
        out.print("<meta charset='UTF-8'>");
        out.print("<title>Add Employee</title>");
        out.print("</head>");
        out.print("<body>");

        out.print("<h2>Add Employee Detail</h2>");
        out.print("<form action='AddEmp' method='post'>");

        out.print("<input type='text' name='name' placeholder='Enter Name'><br><br>");
        out.print("<input type='email' name='email' placeholder='Enter Email'><br><br>");
        out.print("<input type='text' name='address' placeholder='Enter Address'><br><br>");

        out.print("<input type='submit' value='Add EMP'/>");
        out.print("<button type='button'><a href='SelectEmp'>ShowDetails</a></button>");

        out.print("</form>");
        out.print("</body>");
        out.print("</html>");
    }

}
