package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.entities.Note;
import com.helper.FactoryProvider;

public class DeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public DeleteServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {
			int noteId = Integer.parseInt(request.getParameter("noteId"));

			Session session3 = FactoryProvider.getFactory().openSession();
			Transaction tx = session3.beginTransaction();

			Note note = session3.get(Note.class, noteId);
			session3.delete(note);

			tx.commit();
			session3.close();

			response.sendRedirect("ShowNotes.jsp");

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}
