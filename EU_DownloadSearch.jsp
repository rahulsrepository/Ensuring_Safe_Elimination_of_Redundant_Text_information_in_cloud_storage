<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" 
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@page import ="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>
<%@page import ="java.sql.*"%>
<%@page import ="java.io.*"%>
<%@page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@page import="java.security.KeyPair,java.security.KeyPairGenerator"%>
<%@ include file="connect.jsp" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>End User Client</title>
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
      font-family: Arial, sans-serif;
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

    .menu_nav_resize ul li {
      display: inline-block;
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
      text-align: center;
      transition: background-color 0.3s;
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

    h1 {
      color: #000;
      font-size: 36px;
    }

    h2 {
      color: #741b47;
      font-size: 24px;
    }

    label {
      font-size: 16px;
      color: #000;
    }

    input[type="text"] {
      width: 300px;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 5px;
      font-size: 14px;
    }

    .LOGIN {
      padding: 8px 20px;
      font-size: 14px;
      border: none;
      border-radius: 5px;
      background-color: #741b47;
      color: white;
      cursor: pointer;
      margin-top: 10px;
    }

    .LOGIN:hover {
      background-color: #000;
    }

    .sidebar .sb_menu li a {
      color: white;
      font-size: 16px;
      text-decoration: none;
    }

    .sidebar .sb_menu li a:hover {
      text-decoration: underline;
    }

    .info-container {
      background-color: #c7a3b5;
      border: 1px solid #ccc;
      padding: 30px;
      border-radius: 8px;
      margin-top: 50px;
      margin-left: 100px;
      width: 250px;
    }

    .info-container h2 {
      color: black;
      font-size: 20px;
      margin-bottom: 15px;
    }

    .content form table {
      margin-top: 30px;
    }

    .style18 {
      font-size: 16px;
      color: #000;
      font-weight: bold;
    }

  </style>
</head>

<body>
<div class="main">
  <div class="menu_nav">
    <div class="menu_nav_resize">
      <ul>
        <li><button onclick="location.href='EU_Main.jsp'">End User</button></li>
        <li><button onclick="location.href='EU_Login.jsp'">Logout</button></li>
      </ul>
    </div>
    <div class="clr"></div>
  </div>

  <div class="header">
    <div class="header_resize">
      <div class="logo">
        <h1>DEDUCT A Secure Deduplication of Textual Data in Cloud Environments</h1>
      </div>
    </div>
  </div>

  <div class="content">
    <div class="content_resize">
      <div class="mainbar">
        <div class="article">
          <h2>Search File</h2>
          <%
            String fname = request.getParameter("fname");
          %>
          <form action="EU_Download1.jsp" method="post" id="form1">
            <table width="500" border="0" align="center">
              <tr>
                <td><label class="style18">File Name:</label></td>
                <td><input required="required" name="t1" type="text" value="<%=fname%>" /></td>
              </tr>
              <tr>
                <td colspan="2" style="padding-top: 20px;">
                  <input type="submit" name="Submit" value="Req Keys" class="LOGIN" />
                  <input type="submit" name="Submit2" value="Download" class="LOGIN" />
                </td>
              </tr>
            </table>
          </form>
          <p align="right"><a href="EU_Main.jsp" style="font-size: 16px; margin-right: 100px; color: black;">Back</a></p>
        </div>
      </div>

      <div class="sidebar">
        <div class="info-container">
          <h2>End User Menu</h2>
          <ul class="sb_menu">
            <li><a href="EU_Main.jsp">Home</a></li>
            <li><a href="EU_ViewFiles.jsp">View Files</a></li>
            <li><a href="EU_Login.jsp">Logout</a></li>
          </ul>
        </div>
      </div>

      <div class="clr"></div>
    </div>
  </div>

  <div class="footer"></div>
</div>
</body>
</html>
s