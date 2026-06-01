<%@page import="com.helper.FactoryProvider"%>
<%@page import="org.hibernate.Session"%>
<%@page import="com.entities.Note"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit</title>
<%@include file="AllFiles.jsp"%>
</head>

<body>
	<%@include file="Nav.jsp"%>

	<%
		try {
			int noteId = Integer.parseInt(request.getParameter("noteId").trim());
			Session session4 = FactoryProvider.getFactory().openSession();
			Note note = (Note)session4.get(Note.class, noteId);
	%>

	<div class="container mt-4">
		<h2 class="text-center mb-4">Please Fill Your Note</h2>

		<form action="EditServlet" method="post">
			<input type="hidden" name="noteId" value="<%=note.getId()%>">
			
			<div class="mb-3">
				<label class="form-label">Note ID</label> <input type="text"
					class="form-control" value="<%=note.getId()%>" readonly>
			</div>

			<div class="mb-3">
				<label class="form-label">Note Title</label> <input type="text"
					name="title" class="form-control" value="<%=note.getTitle()%>"
					required>
			</div>

			<div class="mb-3">
				<label class="form-label">Note Content</label>
				<textarea name="content" class="form-control" rows="10" required><%=note.getContent()%></textarea>
			</div>

			<div class="text-center">
				<button type="submit" class="btn btn-primary">Update Note</button>
			</div>

		</form>
	</div>

	<%
		session4.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
	%>

</body>
</html>
