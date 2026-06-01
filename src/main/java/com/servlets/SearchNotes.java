package com.servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.query.Query;

import com.entities.Note;
import com.helper.FactoryProvider;

public class SearchNotes extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String queryText = request.getParameter("query");

		Session session = FactoryProvider.getFactory().openSession();

		Query<Note> q = session.createQuery("from Note where title like :q or content like :q", Note.class);
		q.setParameter("q", "%" + queryText + "%");

		List<Note> notes = q.getResultList();

		request.setAttribute("notes", notes);
		request.setAttribute("searchText", queryText);

		session.close();

		request.getRequestDispatcher("SearchResult.jsp").forward(request, response);
	}
}
