package Crud.com;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

/**
 * Servlet implementation class AddEmp
 */
@WebServlet("/AddEmp")
public class AddEmp extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		response.setContentType("text/html");

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String address = request.getParameter("address");

		try {
			Class.forName("com.mysql.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/demo", "root", "root");
			PreparedStatement ps = con.prepareStatement("insert into person (name, email, address) values(?,?,?)");

			ps.setString(1, name);
			ps.setString(2, email);
			ps.setString(3, address);

			int i = ps.executeUpdate();

			if (i > 0) {

				RequestDispatcher rd = request.getRequestDispatcher("SelectEmp");
				rd.include(request, response);
				out.println("Data Successfully Added.");

			} else {
				out.println("Failed!");
			}

		} catch (Exception e) {
			out.println(e);
		}

	}

}
