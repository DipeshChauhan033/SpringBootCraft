<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<%@taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Showing Admin Side Services</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/vendors/linericon/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/font-awesome.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/vendors/owl-carousel/owl.carousel.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/magnific-popup.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/vendors/nice-select/css/nice-select.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <!-- Admin services page CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-services.css">
</head>
<body>

	<div class="page-wrap">

		<div class="top-nav">
			<a href="${pageContext.request.contextPath}/admin/home">Admin Home</a><br><br>
			<a href="${pageContext.request.contextPath}/client/home">Client Home</a><br><br>	
		</div>

		<h3>${serviceDeleteMsg}</h3>

		<div class="services-grid feature_inner">
			<c:forEach var="service" items="${listOfServices }">
				<div class="service-col">
					<div class="feature_item">
						<img src="${pageContext.request.contextPath}/img/services/${service.filename}" alt="WordPress Development">
						<h4>${service.title}</h4>
						<p>${service.description}</p>
					</div>
					<div class="service-actions">
						<a class="btn-update" href="${pageContext.request.contextPath}/admin/updateService?id=${service.id}">Update</a>
						<a class="btn-delete" href="${pageContext.request.contextPath}/admin/deleteService?id=${service.id}&filename=${service.filename}">Delete</a>
					</div>
				</div>
			</c:forEach>
		</div>

	</div>
</body>
</html>
