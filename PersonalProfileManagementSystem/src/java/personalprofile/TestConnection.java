/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.personalprofile;

import java.sql.Connection;
/**
 *
 * @author Gunn
 */
public class TestConnection {
    
    public static void main(String[] args) {

        Connection conn = DBConnection.getConnection();

        if (conn != null) {
            System.out.println("TEST SUCCESSFUL!");
        } else {
            System.out.println("TEST FAILED!");
        }
    }
}

