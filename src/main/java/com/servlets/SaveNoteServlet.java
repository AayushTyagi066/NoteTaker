package com.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.entities.Note;
import com.helper.FactoryProvider;

public class SaveNoteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html");

		try {
			String title = request.getParameter("title");
			String content = request.getParameter("content");

			Note note = new Note(title, content, new Date());

			// Save data using Hibernate
			Session session = FactoryProvider.getFactory().openSession();
			Transaction tx = session.beginTransaction();
			session.save(note);
			tx.commit();
			session.close();

			// Print message and View data
			PrintWriter out = response.getWriter();
			out.println("<html><body>");
			out.println("<h1 style='text-align:center;'>Note added successfully</h1>");
			out.println("<div style='text-align:center;margin-top:20px;'>");
			out.println("<a href='ShowNotes.jsp'>");
			out.println("<button style='padding:10px 20px;font-size:16px;'>View All Notes</button>");
			out.println("</a>");
			out.println("</div>");
			out.println("</body></html>");

		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
