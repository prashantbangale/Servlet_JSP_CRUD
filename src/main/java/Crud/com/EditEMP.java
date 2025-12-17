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
import java.sql.ResultSet;

/**
 * Servlet implementation class EditEMP
 */
@WebServlet("/EditEMP")
public class EditEMP extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		response.setContentType("text/html");

		int id = Integer.parseInt(request.getParameter("u"));

		try {
			Class.forName("com.mysql.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/demo", "root", "root");
			PreparedStatement ps = con.prepareStatement("select * from person  where id='" + id + "'");

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				out.print("<h2>Edit Employee</h2>");
				out.print("<form action='UpdateEMP'>");

				out.print("<input type='hidden' name='id' value='" + rs.getInt("id") + "'>");

				out.print("Name: <input type='text' name='name' value='" + rs.getString("name") + "'><br><br>");
				out.print("Email: <input type='email' name='email' value='" + rs.getString("email") + "'><br><br>");
				out.print("Address: <input type='text' name='address' value='" + rs.getString("address") + "'><br><br>");

				out.print("<input type='submit' value='Update'>");
				out.print("</form>");

			}

		} catch (Exception e) {
			out.println(e);
		}
	}

}
