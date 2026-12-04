/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.personalprofile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author Gunn
 */
@WebServlet(name = "ManageProfileServlet",
        urlPatterns = {"/ManageProfileServlet"})
public class ManageProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("index.html");
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Step 1: Create ProfileBean object
        ProfileBean profile = new ProfileBean();

        // Step 2: Store form data in ProfileBean
        profile.setStudentID(request.getParameter("studentID"));
        profile.setName(request.getParameter("name"));
        profile.setProgramme(request.getParameter("programme"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));

        // Step 3: SQL INSERT statement
        String sql = "INSERT INTO Profile "
                + "(studentID, name, programme, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try {
            Connection conn = DBConnection.getConnection();

            if (conn == null) {
                throw new ServletException("Database connection failed.");
            }

            try (Connection connection = conn;
                 PreparedStatement ps = connection.prepareStatement(sql)) {

                // Step 4: Get data from ProfileBean
                ps.setString(1, profile.getStudentID());
                ps.setString(2, profile.getName());
                ps.setString(3, profile.getProgramme());
                ps.setString(4, profile.getEmail());
                ps.setString(5, profile.getHobbies());
                ps.setString(6, profile.getIntroduction());

                // Step 5: Insert profile into database
                ps.executeUpdate();
            }

            // Step 6: Pass ProfileBean to JSP
            request.setAttribute("profile", profile);
            request.setAttribute("message",
                    "Profile saved successfully!");

            request.getRequestDispatcher("profile.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Unable to save profile.", e);
        }
    }
}