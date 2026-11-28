<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
    
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <link rel="icon" href="${pageContext.request.contextPath}/img/favicon.png" type="image/png">
    <title>Contact Us</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/vendors/linericon/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/font-awesome.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/vendors/owl-carousel/owl.carousel.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/magnific-popup.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/vendors/nice-select/css/nice-select.css">

    <!-- Main CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>

<body>

    <!--================ Start Header Area =================-->
    <%@ include file="header.jsp" %>
    <!--================ End Header Area =================-->

    <!--================ Start Banner Area =================-->
    <section class="banner_area">
        <div class="banner_inner d-flex align-items-center">
            <div class="container">
                <div class="banner_content text-center">
                    <h2>Contact Us</h2>
                   	<h4>${result}</h4>
                    <div class="page_link">
                        <a href="${pageContext.request.contextPath}/client/home">Home</a>
                        <a href="${pageContext.request.contextPath}/client/contact">Contact</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
    <!--================ End Banner Area =================-->

    <!--================ Contact Area =================-->
    <section class="contact_area section_gap">
        <div class="container">
            <div class="row">

                <div class="col-lg-3">
                    <div class="contact_info">

                        <div class="info_item">
                            <i class="lnr lnr-home"></i>
                            <h6>California, United States</h6>
                            <p>Santa Monica Boulevard</p>
                        </div>

                        <div class="info_item">
                            <i class="lnr lnr-phone-handset"></i>
                            <h6>
                                <a href="#">00 (440) 9865 562</a>
                            </h6>
                            <p>Mon to Fri 9am to 6pm</p>
                        </div>

                        <div class="info_item">
                            <i class="lnr lnr-envelope"></i>
                            <h6>
                                <a href="mailto:support@colorlib.com">support@colorlib.com</a>
                            </h6>
                            <p>Send us your query anytime!</p>
                        </div>

                    </div>
                </div>

                
				<div class="col-lg-9">
				    <form class="row contact_form"
				          action="saveContact"
				          method="post"
				          id="contactForm"
				          novalidate="novalidate">
				
				        <div class="col-md-6">
				
				            <!-- Name -->
				            <div class="form-group">
				                <input type="text"
				                       class="form-control"
				                       id="name"
				                       name="name"
				                       placeholder="Enter your name">
				                
				                <c:forEach var="err" items="${errors}">
				                    <c:if test="${err.field == 'name'}">
				                            ${err.defaultMessage}
				                    </c:if>
				                </c:forEach>
				            </div>
				
				            <!-- Email -->
				            <div class="form-group">
				                <input type="email"
				                       class="form-control"
				                       id="email"
				                       name="email"
				                       placeholder="Enter email address">
				
				                <c:forEach var="err" items="${errors}">
				                    <c:if test="${err.field == 'email'}">
				                            ${err.defaultMessage}
				                    </c:if>
				                </c:forEach>
				            </div>
				
				            <!-- Subject -->
				            <div class="form-group">
				                <input type="text"
				                       class="form-control"
				                       id="subject"
				                       name="subject"
				                       placeholder="Enter Subject">
				
				                <c:forEach var="err" items="${errors}">
				                    <c:if test="${err.field == 'subject'}">
				                            ${err.defaultMessage}
				                    </c:if>
				                </c:forEach>
				            </div>
				
				        </div>
				
				        <!-- Message -->
				        <div class="col-md-6">
				            <div class="form-group">
				                <textarea class="form-control"
				                          name="message"
				                          id="message"
				                          rows="5"
				                          placeholder="Enter Message"></textarea>
				
				                <c:forEach var="err" items="${errors}">
				                    <c:if test="${err.field == 'message'}">
				                            ${err.defaultMessage}
				                    </c:if>
				                </c:forEach>
				            </div>
				        </div>
				
				        <!-- Submit Button -->
				        <div class="col-md-12 text-right">
				            <button type="submit" class="primary_btn">
				                <span>Send Message</span>
				            </button>
				        </div>
				
				    </form>
				</div>
				

            </div><br><br><br><br>

             <!-- ===== PASTE NEW MAP HERE ===== -->
		    <div id="mapBox"
		         class="mapBox"
		         style="width:100%; height:450px; margin:40px 0 0 0; padding:0; line-height:0; overflow:hidden;">
		        <iframe
		            src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3670.0537409607596!2d72.56368557638801!3d23.095128479123385!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x395e83086ace52b7%3A0x69af4d105301fc69!2sASHRAYA-10%20APARTMENT%2C%20Kali%2C%20Ahmedabad%2C%20Gujarat%20382470!5e0!3m2!1sen!2sin!4v1795886809061!5m2!1sen!2sin"
		            style="width:100%; height:100%; border:0; display:block;"
		            allowfullscreen=""
		            loading="lazy"
		            referrerpolicy="strict-origin-when-cross-origin">
		        </iframe>
		    </div>
		    <!-- ===== END MAP ===== -->
        </div>
    </section><br><br><br><br>
    <!--================ Contact Area =================-->

    <!--================ Start Footer Area =================-->
    <%@ include file="footer.jsp" %>
    <!--================ End Footer Area =================-->

    <!-- Optional JavaScript -->
    <script src="${pageContext.request.contextPath}/js/jquery-3.2.1.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/popper.js"></script>
    <script src="${pageContext.request.contextPath}/js/bootstrap.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/stellar.js"></script>
    <script src="${pageContext.request.contextPath}/js/jquery.magnific-popup.min.js"></script>
    <script src="${pageContext.request.contextPath}/vendors/nice-select/js/jquery.nice-select.min.js"></script>
    <script src="${pageContext.request.contextPath}/vendors/isotope/imagesloaded.pkgd.min.js"></script>
    <script src="${pageContext.request.contextPath}/vendors/isotope/isotope-min.js"></script>
    <script src="${pageContext.request.contextPath}/vendors/owl-carousel/owl.carousel.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/jquery.ajaxchimp.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/mail-script.js"></script>


<script src="${pageContext.request.contextPath}/js/theme.js"></script>
   

</body>
</html>