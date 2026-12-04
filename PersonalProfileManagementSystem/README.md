# CSC584 - Individual Assignment 2

## **Personal Profile Management System**



#### **Student Information**

#### **Student Name**: Wardina Udzma Binti Abd Ghani

#### **Student ID**:2025396683



##### **1.0 Project Description**

Personal Profile Management System is a web-based application to store and manage students profile information through database. This system is an extension of the Personal Profile Application created in Assignment 1, extends it with database functionality to enable efficient storing and retrieval of student information.



The app enables the input of the users' information from an HTML form. This information is used to process the information submitted from a web page and is stored in the Apache Derby database via JDBC. Users are also able to see the information they have entered, download all of the registered student profiles, and filter student profile information by programme and hobbies.



The primary goal of this project is to show how the technologies of HTML, Java Servlet, JavaBean, JSP, JDBC and database technologies are integrated at the same time, and to apply the Model-View-Controller (MVC) architecture.



##### **2.0 Technologies Used**

The Personal Profile Management System was developed using the following technologies and development tools:

* HTML - Designs profile input form and webpage structure.
* CSS - Styles the application and offers a consistent user interface.
* Java - Carries out the logic of the program.
* Java Servlet - Gets the user's requests and responds to forms.
* JavaBean - Stores student profile information with private attributes and getter and setter methods.
* JSP (JavaServer Pages) - Shows user profile and database information.
* JDBC - Creates a link between the Java application and the database.
* Apache Derby Database - Records student information about themselves.
* GlassFish Server - Installs and runs the web app.
* NetBeans IDE - Used in the management and development of the project.



##### **3.0 Implemented Features**

The system offers an additional filtering option which enables the students records to be filtered by programmes and hobbies. 



**3.1 Add Student Profile**

Allows users to enter their personal data in an HTML form. The form asks the student to provide his/her name, student ID, programme, email, hobbies, and short introduction.

Once submitted, the java servlets will process the information and save it into the database with the help of JDBC.



**3.2** **View Submitted Profile**

After successfully submitting the form, users are redirected to the profile page. This page will show student information submitted, and a message that the student profile has been successfully saved.



**3.3** **View All Student Profiles**

This is a functionality that allows the user to retrieve all the records of the student profile that was stored in the database and view them. Information is presented in a structured and readable format, with the student ID, name, programme, email, hobbies and introduction.



**3.4 Filter Student Profiles**

The system offers an extra filtering option that allows students' records to be filtered according to programme and hobbies. The following is a list of the filtering functions:

* The filter Programme: Displays student profiles which match the entered programme.
* Filter by Hobbies: Student Profiles that contain the specified hobby.
* Combined Filtering: Enables the user to use the programme and hobbies filter at the same time.
* Clear Filter: Clears the filters and shows all students.


##### **4.0 Database Information**

A student profile information is stored in an Apache Derby database in the application.

\- Database Name:StudentProfilesDB

\- Table Name:Profile



**The Profile table contains:**

|Field Name|Data Type|Description|
|-|-|-|
|studentID|VARCHAR(20)|Unique student identification number and a primary key|
|name|VARCHAR(100)|Student's full name|
|programme|VARCHAR(100)|Student's academic programme|
|email|VARCHAR(100)|Student's email address|
|hobbies|VARCHAR(255)|Student's hobbies and interest|
|introduction|VARCHAR(500)|Student's short self-introduction|



The SQL database creation script is provided in `database.sql`.



##### **5.0 MODEL-VIEW-CONTROLLER (MVC) Architecture**

The Personal Profile Management System is designed using Model-View-Controller (MVC) architecture, which organizes the components and has a separate responsibilities in the application. The MVC architecture has the following parts:



**5.1 Model - ProfileBean.java**

The Model is the representation of the data in the application. Student profile information is stored in ProfileBean via private attributes, constructors and public get and set methods.



**5.2 View - JSP Pages and HTML**

The View is the user interface to the application. It has the following pages:

* index.html - The HTML form for users to enter their information into.
* profile.jsp. - Displays the submitted student profile information.
* viewProfiles.jsp - Allows for viewing of all the registered student profiles and functions as a filter.



**5.3 Controller - ManageProfileServlet.java**

The Controller processes the information submitted by users and receives the requests. ManageProfileServlet.java is used to receive data from the form, construct a ProfileBean object and insert this data into the database on the Web server using JDBC. It also forwards the submitted profile information to the proper JSP page to be displayed.



##### **6.0 System Screenshots** 

Screenshots of the application will be included below.



1\. Main Profile Form
![Main Profile Form](screenshot/Main%20Profile%20Form.png)

2\. Submitted Profile Information
![Submitted Profile Information](screenshot/Submitted%20Profile%20Information.png)

3\. View All Student Profiles
![View All Student Profiles](screenshot/View%20All%20Student%20Profiles%20.png)

4\. Filter Profiles by Programme
![Filter Profiles by Programme](screenshot/Filter%20Profile%20by%20Programme.png)

5\. Filter Profiles by Hobbies
![Filter Profiles by Hobbies](screenshot/Filter%20Profile%20by%20Hobbies.png)

6\. Filter combined by Programme and Hobbies
![Filter Combined](screenshot/Filter%20combined%20by%20Programme%20and%20Hobbies.png)
	
7\. Filter Profiles with No Matching Results
![No Matching Results](screenshot/Filter%20Profiles%20with%20No%20Matching%20Results.png)

8\. Personal Profile Form
![Personal Profile Form](screenshot/Personal%20Profile%20Form.png)

##### **7.0 Conclusion**

To conclude, the Personal Profile Management System is a successful example of the integration of various technologies such as HTML, CSS, Java Servlet, JavaBean, JSP, JDBC and Apache Derby database in the creation of a web application driven by a database.



The system enables users to add and store students' profile details, check that a student has submitted a profile, retrieve all the registered students' profile and filter students' profiles based on programme and hobbies.



In addition, the Model-View-Controller (MVC) architecture structure helps structure the application into distinct parts, simplifying the system maintenance and administration.



Overall, the end goal of this project is to give hands-on development experience of creating a web-based database application where the initial Personal Profile Application (Assignment 1) is extended in functionality.

