<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>NoteTaker - Home</title>
<%@ include file="AllFiles.jsp"%>
<link href="css/style.css">
</head>
<body>

	<%@ include file="Nav.jsp"%>

	<div class="container hero mt-5">
		<h1 class="fw-bold display-4">Welcome to NoteTaker</h1>
		<p class="text-muted fs-5">Create, save, and manage your notes easily</p>

		<a href="AddNotes.jsp" class="btn btn-primary btn-lg">Add Your Note</a>

		<div class="card shadow-sm p-3 bg-body rounded mt-4">
			<img alt="Notepad" src="image/notepad.png"
				class="img-fluid mx-auto d-block">
		</div>
	</div>
	<footer class="text-center mb-3 text-muted"> &copy; 2026 NoteTaker. All rights reserved. </footer>


</body>
</html>
