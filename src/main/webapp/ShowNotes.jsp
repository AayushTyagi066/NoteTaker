<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ page import="java.util.List"%>
<%@ page import="org.hibernate.Session"%>
<%@ page import="org.hibernate.Query"%>
<%@ page import="com.entities.Note"%>
<%@ page import="com.helper.FactoryProvider"%>

<!DOCTYPE html>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Show Notes</title>

<%@ include file="AllFiles.jsp"%>

</head>

<body>

	<%@ include file="Nav.jsp"%>

	<div class="container mt-4">
		<h2 class="text-center mb-4">All Notes</h2>

		<div class="row justify-content-center">

			<%
				Session session2 = FactoryProvider.getFactory().openSession();
				Query q = session2.createQuery("from Note");
				List<Note> list = q.list();

				for (Note note : list) {
			%>
			<div class="col-md-6 col-lg-5 mb-4">
				<div class="card note-card">
					<div class="text-center mt-3">
						<img src="image/notepad.png" class="img-fluid"
							style="max-width: 80px;" alt="note">
					</div>

					<div class="card-body text-center">
						<h5 class="card-title"><%=note.getTitle()%></h5>
						<p class="card-text"><%=note.getContent()%></p>
						<p class="card-text"><strong><%= note.getDate() %></strong></p>

						<div class="d-flex justify-content-center gap-3">
							<a href="Edit.jsp?noteId=<%=note.getId() %>" class="btn btn-outline-primary btn-sm">Edit</a> 
							<a href="DeleteServlet?noteId=<%=note.getId() %>" class="btn btn-outline-danger btn-sm">Delete</a>
						</div>
					</div>
				</div>
			</div>
			<%
				}
				session2.close();
			%>

		</div>
	</div>

</body>
</html>
