<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	
	<a href="${pageContext.request.contextPath}/admin/home">Admin Home</a><br><br>
	<a href="${pageContext.request.contextPath}/client/home">Client Home</a><br><br>
	
	<h2>${resumeError}</h2>
	<h2>${result}</h2>
	<form action="uploadResume" method="post" enctype="multipart/form-data">
		<input type="file" name="resume">
		 <button>Upload</button>
	</form>
</body>
</html>