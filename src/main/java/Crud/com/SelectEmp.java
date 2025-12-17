package Crud.com;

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

@WebServlet("/SelectEmp")
public class SelectEmp extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		PrintWriter out = response.getWriter();
		response.setContentType("text/html");

		try {
			Class.forName("com.mysql.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/demo", "root", "root");
			PreparedStatement ps = con.prepareStatement("select * from person");

			ResultSet rs = ps.executeQuery(); 
            out.print("<h2>Employee Details</h2>");
			out.print("<style> table,th,td {border: 2px solid black;}</style>");
			out.print("<button><a href='AddEmp.html'>Add EMP</a></button><br>");
			out.print("<table>");
			out.print("<tr>");
			out.print("<th>Id</th>");
			out.print("<th>Name</th>");
			out.print("<th>Email</th>");
			out.print("<th>Address</th>");
			out.print("<th colspan='2'>Action</th>");
			out.print("</tr>");
			while (rs.next()) {
				out.print("<tr>");
				out.print("<td>" + rs.getString("id") + "</td>");
				out.print("<td>" + rs.getString("name") + "</td>");
				out.print("<td>" + rs.getString("email") + "</td>");
				out.print("<td>" + rs.getString("address") + "</td>");
				out.print("<td><a href='EditEMP?u=" + rs.getInt("id") + "'>Edit</a></td>");
				out.print("<td><a href='DeleteEmp?d=" + rs.getInt("id") + "'>Delete</a></td>");
				out.print("</tr>");

			}
			out.print("</table>");

		} catch (Exception e) {
			out.println(e);
		}

	}

}
