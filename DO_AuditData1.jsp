<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" 
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*, java.security.Key, java.util.Random, javax.crypto.Cipher, javax.crypto.spec.SecretKeySpec, org.bouncycastle.util.encoders.Base64" %>
<%@ page import="java.sql.*, java.io.PrintStream, java.io.FileOutputStream, java.io.FileInputStream, java.security.DigestInputStream, java.math.BigInteger, java.security.MessageDigest, java.io.BufferedInputStream" %>
<%@ page import="java.security.KeyPair, java.security.KeyPairGenerator" %>
<%@ page import="java.text.SimpleDateFormat, java.util.Date" %>
<%@ include file="connect.jsp" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>Cloud - Audit Data Status</title>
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

    .content h2 {
      text-align: center;
      color: #741b47;
      margin-top: 20px;
    }

    h3 {
      color: #741b47;
      text-align: center;
    }

    .style1 {
      font-size: 14px;
      font-weight: bold;
    }

    .gadget {
      background-color: #c7a3b5;
      padding: 20px;
      border-radius: 8px;
      width: 300px;
      margin-top: 300px;
      margin-left: 100px;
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
  </style>
</head>

<body>
<div class="main">
  <div class="menu_nav">
    <div class="menu_nav_resize">
      <ul>
        <li><button onclick="location.href='C_Login.jsp'">Initiator</button></li>
        <li><button onclick="location.href='C_Login.jsp'">Logout</button></li>
      </ul>
    </div>
    <div class="clr"></div>
  </div>

  <div class="header">
    <div class="header_resize">
      <div class="logo">
        <h1 style="color: #000; font-size: 36px;">DEDUCT A Secure Deduplication of Textual Data in Cloud Environments</h1>
      </div>
    </div>
  </div>

  <div class="content">
    <div class="content_resize">
      <div class="mainbar">
        <div class="article">
          <h2>Audit Data Status</h2>
          <%
            String s1="",s2="",s3="",s4="",s6="",s7="";
            int i=0;

            try {
              String fname = request.getParameter("fname");
              String query = "SELECT * FROM cloudserver WHERE fname='" + fname + "'";
              Statement st = connection.createStatement();
              ResultSet rs = st.executeQuery(query);
              if (rs.next()) {
                i = rs.getInt(1);
                s2 = rs.getString(2);
                s3 = rs.getString(4);
                s6 = rs.getString(8);
                s7 = rs.getString(10);

                String query1 = "SELECT * FROM ownerfiles WHERE fname='" + fname + "'";
                Statement st1 = connection.createStatement();
                ResultSet rs1 = st1.executeQuery(query1);
                if (rs1.next()) {
                  s4 = rs1.getString(4);

                  if (s3.equalsIgnoreCase(s4)) {
          %>
                    <h3>File Is Safe!</h3>
                    <p style="text-align:center;"><a href="DO_AuditData.jsp">Back</a></p>
          <%
                  } else {
          %>
                    <h3>File Is Not Safe!</h3>
                    <p style="text-align:center;">
                      <a href="DO_Log.jsp?fname=<%=s2%>" class="style1"><%=s6%></a><br /><br />
                      <a href="DO_AuditData.jsp">Back</a>
                    </p>
          <%
                  }
                }
              }
              connection.close();
            } catch (Exception e) {
              out.println("Error: " + e.getMessage());
            }
          %>
        </div>
      </div>

      <div class="sidebar">
        <div class="gadget">
          <h2 class="star" style="color:black;">Menu</h2>
          <ul class="sb_menu">
            <li><a href="DO_Main.jsp" style="margin-left: 30px; color:white;">Home</a></li>
            <li><a href="DO_Login.jsp" style="margin-left: 30px; color:white;">Logout</a></li>
          </ul>
        </div>
      </div>

      <div class="clr"></div>
    </div>
  </div>

  <div class="footer"></div>
</div>
<div align="center"></div>
</body>
</html>
