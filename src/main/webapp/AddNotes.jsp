<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Add Notes</title>

<%@ include file="AllFiles.jsp" %>
</head>

<body>

<%@ include file="Nav.jsp" %>

<div class="container mt-4">

    <h2 class="text-center mb-4">Please Fill Your Note</h2>

    <form action="SaveNoteServlet" method="post">

        <div class="mb-3">
            <label class="form-label">Note Title</label>
            <input type="text" name="title" class="form-control" Placeholder="Enter Title" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Note Content</label>
            <textarea name="content" class="form-control" rows="10" Placeholder="Enter Content" required></textarea>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-primary">Save Note</button>
        </div>

    </form>

</div>

</body>
</html>
