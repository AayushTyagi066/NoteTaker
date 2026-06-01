package com.servlets;

import java.io.IOException;
import java.util.Date;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.entities.Note;
import com.helper.FactoryProvider;

public class EditServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int noteId = Integer.parseInt(request.getParameter("noteId"));
            String title = request.getParameter("title");
            String content = request.getParameter("content");

            Session session = FactoryProvider.getFactory().openSession();
            Transaction tx = session.beginTransaction();

            Note note = session.get(Note.class, noteId);

            if (note != null) {
                note.setTitle(title);
                note.setContent(content);
                note.setDate(new Date());
            }

            tx.commit();
            session.close();

            response.sendRedirect("ShowNotes.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
