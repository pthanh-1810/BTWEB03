<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<title>Add Category</title>
</head>
<body>
	<h1>Add Category</h1>

	<c:url value="/admin/category/add" var="addUrl" />

	<form action="${addUrl}" method="post" enctype="multipart/form-data">
		<div>
			<label>Name:</label> <input type="text" name="name"
				placeholder="Enter category name" />
		</div>
		<div>
			<label>Icon:</label> <input type="file" name="icon" />
		</div>
		<button type="submit">Add</button>
		<button type="reset">Reset</button>
	</form>
</body>
</html>
