<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<title>Edit Category</title>
</head>
<body>
	<h1>Edit Category</h1>

	<c:url value="/admin/category/edit" var="editUrl" />
	<c:url value="/image?fname=${category.icon}" var="imgUrl" />

	<form action="${editUrl}" method="post" enctype="multipart/form-data">
		<input type="hidden" name="id" value="${category.id}" />
		<div>
			<label>Name:</label> <input type="text" name="name"
				value="${category.name}" />
		</div>
		<div>
			<img width="100" src="${imgUrl}" alt="Icon" /> <label>Icon:</label>
			<input type="file" name="icon" />
		</div>
		<button type="submit">Edit</button>
		<button type="reset">Reset</button>
	</form>
</body>
</html>
