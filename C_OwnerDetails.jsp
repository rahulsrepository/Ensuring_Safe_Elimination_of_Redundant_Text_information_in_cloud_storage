<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*, java.security.Key, java.security.KeyPair, java.security.KeyPairGenerator, javax.crypto.Cipher, javax.crypto.spec.SecretKeySpec, org.bouncycastle.util.encoders.Base64, java.sql.*, java.io.*, java.math.BigInteger, java.security.MessageDigest, java.text.SimpleDateFormat" %>
<%@ include file="connect.jsp" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>Cloud - Authorize Data Owners</title>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
  <link href="style.css" rel="stylesheet" type="text/css" />
  <script type="text/javascript" src="js/cufon-yui.js"></script>
  <script type="text/javascript" src="js/arial.js"></script>
  <script type="text/javascript" src="js/cuf_run.js"></script>

  <style type="text/css">
    body {
      margin: 0;
      padding: 0;
      background-color: white;
    }

    .main {
      background-color: white;
    }

    .menu_nav_resize ul {
      list-style: none;
      padding: 0;
      margin: 0;
      display: flex;
      gap: 10px;
      flex-wrap: wrap;
    }

    .menu_nav_resize ul li button {
      background-color: #741b47;
      margin-top: 20px;
      border: none;
      color: white;
      padding: 10px 0;
      width: 200px;
      font-size: 16px;
      border-radius: 5px;
      cursor: pointer;
      transition: background-color 0.3s;
      text-align: center;
    }

    .menu_nav_resize ul li button:hover {
      background-color: #000;
    }

    .header_resize {
      background-image: url('images/banner1.svg');
      background-size: cover;
      width: 1400px;
      padding: 20px;
      background-repeat: no-repeat;
      background-position: center;
    }

    table {
      width: 80%;
      margin: 30px auto;
      border-collapse: collapse;
      font-size: 14px;
    }

    th, td {
      border: 1px solid #ccc;
      padding: 10px;
      text-align: left;
    }

    th {
      background-color: #741b47;
      color: white;
      text-align: center;
    }

    td img {
      display: block;
      margin: auto;
    }

    .content h2 {
      text-align: center;
      color: #741b47;
    }

    .sidebar .gadget h2 {
      color: #741b47;
      font-size: 18px;
    }

    .sb_menu li a {
      color: #fff;
      text-decoration: none;
      font-size: 16px;
      display: block;
      margin-bottom: 8px;
    }

    .sb_menu li a:hover {
      text-decoration: underline;
    }

    .gadget {
      background-color: #c7a3b5;
      padding: 20px;
      border-radius: 8px;
      width: 300px;
      margin-top: 300px;
      margin-left: 100px;
    }
  </style>
</head>
<body>
  <div class="main">
    <!-- Menu -->
    <div class="menu_nav">
      <div class="menu_nav_resize">
        <ul>
          <li><button onClick="location.href='C_Login.jsp'">Cloud</button></li>
          <li><button onClick="location.href='C_Login.jsp'">Logout</button></li>
        </ul>
      </div>
      <div class="clr"></div>
    </div>

    <!-- Header -->
    <div class="header">
      <div class="header_resize">
        <div class="logo">
          <h1 style="color: #000; font-size: 36px;">DEDUCT A Secure Deduplication of Textual Data in Cloud Environments</h1>
        </div>
      </div>
    </div>

    <!-- Content -->
    <div class="content">
      <div class="content_resize">
        <div class="mainbar">
          <div class="article">
            <h2>Authorize Data Owner</h2>
            <%
              String doname = request.getParameter("name");
              String s1, s2, s3, s4, s5;
              int i = 0;
              try {
                String query = "SELECT * FROM downer WHERE name='" + doname + "'";
                Statement st = connection.createStatement();
                ResultSet rs = st.executeQuery(query);
                if (rs.next()) {
                  i = rs.getInt(1);
                  s1 = rs.getString(2); // Name
                  s2 = rs.getString(4); // Email
                  s3 = rs.getString(5); // Mobile
                  s4 = rs.getString(6); // Address
                  s5 = rs.getString(7); // DOB
            %>
            <table>
              <tr>
                <th colspan="2">Data Owner Profile</th>
              </tr>
              <tr>
                <td colspan="2" style="text-align:center;">
                  <img src="ownprofileimage.jsp?imgid=<%=i%>" style="width:200px; height:230px;" />
                </td>
              </tr>
              <tr>
                <td><strong>Name:</strong></td>
                <td><%= s1 %></td>
              </tr>
              <tr>
                <td><strong>Email:</strong></td>
                <td><%= s2 %></td>
              </tr>
              <tr>
                <td><strong>Mobile:</strong></td>
                <td><%= s3 %></td>
              </tr>
              <tr>
                <td><strong>Address:</strong></td>
                <td><%= s4 %></td>
              </tr>
              <tr>
                <td><strong>Date of Birth:</strong></td>
                <td><%= s5 %></td>
              </tr>
            </table>
            <% } else { %>
              <p style="text-align:center; color:red;">No Data Owner found with name: <%= doname %></p>
            <% }
              connection.close();
              } catch (Exception e) {
                out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
              }
            %>
            <p align="right"><a href="C_Main.jsp" style="margin-right: 100px; font-size: 16px; color: black;">Back</a></p>
          </div>
        </div>

        <!-- Sidebar -->
        <div class="sidebar">
          <div class="gadget">
            <h2 class="star" style="color:black;">Menu</h2>
            <ul class="sb_menu">
              <li><a href="C_Main.jsp" style="margin-left: 30px; color:white;">Home</a></li>
              <li><a href="C_AuthoUser.jsp" style="margin-left: 30px; color:white;">Authorize End Users</a></li>
              <li><a href="C_Login.jsp" style="margin-left: 30px; color:white;">Logout</a></li>
            </ul>
          </div>
        </div>

        <div class="clr"></div>
      </div>
    </div>

    <!-- Footer Placeholder -->
    <div class="footer"></div>
  </div>
</body>
</html>
