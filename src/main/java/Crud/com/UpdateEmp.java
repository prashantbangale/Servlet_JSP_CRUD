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
 * Servlet implementation class ShowInfo
 */
@WebServlet("/UpdateEMP")
public class UpdateEmp extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		response.setContentType("text/html");

		int id = Integer.parseInt(request.getParameter("id"));
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String address = request.getParameter("address");

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/demo", "root", "root");

			PreparedStatement ps = con.prepareStatement("UPDATE person SET name=?, email=?, address=? WHERE id=?");

			ps.setString(1, name);
			ps.setString(2, email);
			ps.setString(3, address);
			ps.setInt(4, id);

			ps.executeUpdate();

			RequestDispatcher rd = request.getRequestDispatcher("SelectEmp");
			rd.include(request, response);

			out.print("Record Updated Successfully!");

		} catch (Exception e) {
			out.println(e);
		}

	}

}
