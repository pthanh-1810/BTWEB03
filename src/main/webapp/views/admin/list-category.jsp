<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<title>List Category</title>
</head>
<body>
	<h1>List Category</h1>

	<c:url value="/admin/category/add" var="addUrl" />
	<a href="${addUrl}">Add New</a>

	<table border="1">
		<tr>
			<th>STT</th>
			<th>Icon</th>
			<th>Name</th>
			<th>Actions</th>
		</tr>
		<c:forEach items="${cateList}" var="cate" varStatus="st">
			<tr>
				<td>${st.index + 1}</td>
				<c:url value="/image?fname=${cate.icon}" var="imgUrl" />
				<td><img height="150" width="200" src="${imgUrl}" /></td>
				<td>${cate.name}</td>
				<td><c:url value="/admin/category/edit?id=${cate.id}"
						var="editUrl" /> <c:url
						value="/admin/category/delete?id=${cate.id}" var="delUrl" /> <a
					href="${editUrl}">Edit</a> | <a href="${delUrl}">Delete</a></td>
			</tr>
		</c:forEach>
	</table>
</body>
</html>
