<%-- 
    Document   : profile
    Created on : Nov 29, 2026, 10:20:34 PM
    Author     : Gunn
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.personalprofile.ProfileBean"%>

<%
    ProfileBean profile =
        (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Personal Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <div class="bg-shape top-left"></div>
    <div class="bg-shape bottom-right"></div>

    <div class="container">

        <div class="title-wrapper">
            <h1>My Personal Profile</h1>
        </div>

        <p class="subtitle">
            Here is your submitted personal information.
        </p>

        <div class="card">

            <div class="section-title">
                Profile Information
            </div>

            <p class="subtitle">
                <%= request.getAttribute("message") %>
            </p>

            <div class="info-list">

                <div class="info-row">
                    <div class="label">Name</div>
                    <div class="value">
                        <%= profile.getName() %>
                    </div>
                </div>

                <div class="info-row">
                    <div class="label">Student ID</div>
                    <div class="value">
                        <%= profile.getStudentID() %>
                    </div>
                </div>

                <div class="info-row">
                    <div class="label">Programme</div>
                    <div class="value">
                        <%= profile.getProgramme() %>
                    </div>
                </div>

                <div class="info-row">
                    <div class="label">Email</div>
                    <div class="value">
                        <%= profile.getEmail() %>
                    </div>
                </div>

                <div class="info-row">
                    <div class="label">Hobbies</div>
                    <div class="value">
                        <%= profile.getHobbies() %>
                    </div>
                </div>

                <div class="info-row">
                    <div class="label">
                        Short Self-Introduction
                    </div>
                    <div class="value">
                        <%= profile.getIntroduction() %>
                    </div>
                </div>

            </div>

            <a href="index.html" class="btn-back">
                Back to Form
            </a>

        </div>

        <p class="footer-text">
            Thank you for visiting
        </p>

    </div>

</body>
</html>
