<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>NoteTaker</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link href="css/style.css" rel="stylesheet">
</head>
<body>

	<div class="container-fluid m-0 p-0">
		<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
			<div class="container">
				<a class="navbar-brand fw-bold" href="index.jsp"> NoteTaker</a>

				<button class="navbar-toggler" type="button"
					data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
					<span class="navbar-toggler-icon"></span>
				</button>

				<div class="collapse navbar-collapse" id="navbarSupportedContent">
					<ul class="navbar-nav me-auto mb-2 mb-lg-0">
						<li class="nav-item"><a class="nav-link active"
							href="index.jsp">Home</a></li>

						<li class="nav-item"><a class="nav-link" href="AddNotes.jsp">Add
								Note</a></li>

						<li class="nav-item"><a class="nav-link" href="ShowNotes.jsp">Show
								Notes</a></li>
					</ul>

					<form class="d-flex" action="SearchNotes" method="get">
						<input class="form-control me-2" type="search" name="query"
							placeholder="Search notes" required>
						<button class="btn btn-success" type="submit">Search</button>
					</form>

				</div>
			</div>
		</nav>


	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
