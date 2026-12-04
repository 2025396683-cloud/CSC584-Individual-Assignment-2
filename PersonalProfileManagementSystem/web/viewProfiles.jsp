<%-- 
    Document   : viewProfiles
    Created on : Nov 29, 2026, 10:25:10 PM
    Author     : Gunn
--%>

<%-- Assignment 2 verification --%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="com.personalprofile.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Profiles</title>
    <link rel="stylesheet" href="css/style.css">

    <style>

        /* Wider page layout */
        .container {
            width: 96%;
            max-width: 1500px;
            margin: 0 auto;
        }

        .card {
            width: 100%;
            box-sizing: border-box;
        }

        /* Student table */
        .table-container {
            width: 100%;
            margin-top: 20px;
        }

        .profile-table {
            width: 100%;
            table-layout: fixed;
            border-collapse: collapse;
            font-size: 12px;
            background-color: #fffaf5;
            border-radius: 10px;
        }

        .profile-table th {
            background-color: #b98e72;
            color: white;
            padding: 12px 7px;
            text-align: left;
            vertical-align: middle;
            font-size: 12px;
        }

        .profile-table td {
            padding: 12px 7px;
            border-bottom: 1px solid #ead9ca;
            color: #765c4b;
            vertical-align: top;
            line-height: 1.5;
            overflow-wrap: break-word;
            word-break: normal;
        }

        .profile-table tr:nth-child(even) {
            background-color: #f4e7db;
        }

        .profile-table tr:hover {
            background-color: #ead5c3;
        }

        /* Filter section */
        .filter-section {
            margin-top: 20px;
        }

        .filter-buttons {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            align-items: center;
        }

        /* Record count */
        .record-count {
            margin-top: 18px;
            color: #8b6b55;
            font-size: 13px;
            font-weight: bold;
        }

        .no-result {
            text-align: center;
            padding: 25px;
            color: #8b6b55;
        }

    </style>
</head>

<body>

    <div class="bg-shape top-left"></div>
    <div class="bg-shape bottom-right"></div>

    <div class="container">

        <div class="title-wrapper">
            <h1>Student Profiles</h1>
        </div>

        <p class="subtitle">
            View and manage all registered student profiles.
        </p>

        <div class="card">

            <div class="section-title">
                All Student Records
            </div>

            <div class="filter-section">

                <form action="viewProfiles.jsp" method="get">

                    <div class="form-group">
                        <label>Filter by Programme</label>

                        <input type="text" name="programme"
                               placeholder="Enter programme name"
                               value="<%= request.getParameter("programme") != null
                                   ? request.getParameter("programme") : "" %>">
                    </div>

                    <div class="form-group">
                        <label>Filter by Hobbies</label>

                        <input type="text" name="hobbies"
                               placeholder="Enter hobbies"
                               value="<%= request.getParameter("hobbies") != null
                                   ? request.getParameter("hobbies") : "" %>">
                    </div>

                    <div class="filter-buttons">

                        <button type="submit" class="btn-submit">
                            Apply Filter
                        </button>

                        <a href="viewProfiles.jsp" class="btn-back">
                            Clear Filter
                        </a>

                    </div>

                </form>

            </div>

            <%
                Connection conn = null;
                PreparedStatement ps = null;
                ResultSet rs = null;

                boolean found = false;
                int count = 0;

                try {

                    conn = DBConnection.getConnection();

                    if (conn == null) {
                        throw new Exception("Database connection failed.");
                    }

                    String programmeFilter =
                        request.getParameter("programme");

                    String hobbiesFilter =
                        request.getParameter("hobbies");

                    String sql = "SELECT * FROM Profile WHERE 1=1";

                    if (programmeFilter != null
                            && programmeFilter.trim().length() > 0) {

                        sql += " AND LOWER(programme) LIKE LOWER(?)";
                    }

                    if (hobbiesFilter != null
                            && hobbiesFilter.trim().length() > 0) {

                        sql += " AND LOWER(hobbies) LIKE LOWER(?)";
                    }

                    ps = conn.prepareStatement(sql);

                    int parameterIndex = 1;

                    if (programmeFilter != null
                            && programmeFilter.trim().length() > 0) {

                        ps.setString(parameterIndex++,
                                "%" + programmeFilter.trim() + "%");
                    }

                    if (hobbiesFilter != null
                            && hobbiesFilter.trim().length() > 0) {

                        ps.setString(parameterIndex++,
                                "%" + hobbiesFilter.trim() + "%");
                    }

                    rs = ps.executeQuery();

            %>

            <div class="table-container">

                <table class="profile-table">

                    <colgroup>
                        <col style="width: 5%">
                        <col style="width: 12%">
                        <col style="width: 10%">
                        <col style="width: 17%">
                        <col style="width: 18%">
                        <col style="width: 12%">
                        <col style="width: 26%">
                    </colgroup>

                    <thead>
                        <tr>
                            <th>No.</th>
                            <th>Student ID</th>
                            <th>Name</th>
                            <th>Programme</th>
                            <th>Email</th>
                            <th>Hobbies</th>
                            <th>Introduction</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        while (rs.next()) {

                            found = true;
                            count++;
                    %>

                        <tr>

                            <td><%= count %></td>

                            <td>
                                <%= rs.getString("studentID") %>
                            </td>

                            <td>
                                <%= rs.getString("name") %>
                            </td>

                            <td>
                                <%= rs.getString("programme") %>
                            </td>

                            <td>
                                <%= rs.getString("email") %>
                            </td>

                            <td>
                                <%= rs.getString("hobbies") %>
                            </td>

                            <td>
                                <%= rs.getString("introduction") %>
                            </td>

                        </tr>

                    <%
                        }

                        if (!found) {
                    %>

                        <tr>
                            <td colspan="7" class="no-result">
                                No student profiles found.
                            </td>
                        </tr>

                    <%
                        }
                    %>

                    </tbody>

                </table>

            </div>

            <p class="record-count">
                Total Records Found: <%= count %>
            </p>

            <%
                } catch (Exception e) {
            %>

                <p>Error retrieving profiles:
                    <%= e.getMessage() %>
                </p>

            <%
                } finally {

                    try {
                        if (rs != null) rs.close();
                    } catch (Exception e) {}

                    try {
                        if (ps != null) ps.close();
                    } catch (Exception e) {}

                    try {
                        if (conn != null) conn.close();
                    } catch (Exception e) {}

                }
            %>

            <br>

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
