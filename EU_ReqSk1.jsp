<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ page import="java.util.*, java.sql.*, java.security.*, java.text.SimpleDateFormat, java.util.Date,
                 javax.crypto.Cipher, javax.crypto.spec.SecretKeySpec,
                 org.bouncycastle.util.encoders.Base64" %>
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
      text-align: center;
      color: #741b47;
    }

    table {
      width: 80%;
      margin: 20px auto;
      border-collapse: collapse;
      font-size: 14px;
    }

    th, td {
      border: 1px solid #ccc;
      padding: 12px;
      text-align: center;
      background-color: #f9f9f9;
    }

    th {
      background-color: #741b47;
      color: white;
    }

    td {
      font-weight: bold;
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
      margin-left: 30px;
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

    .style31 {
      text-align: center;
      color: #741b47;
    }

    .style28 {
      text-align: center;
    }

    .style3 {
      color: black;
      font-size: 16px;
    }
  </style>
</head>
<body>
<div class="main">
  <div class="menu_nav">
    <div class="menu_nav_resize">
      <ul>
        <li><button onclick="location.href='EU_Login.jsp'">End User Client</button></li>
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
          <h2>Request Secret Key</h2>
          <%
            try {
              String owner = request.getParameter("t142");
              String fname = request.getParameter("t14");
              String uname = (String) application.getAttribute("uname");
              String generate = "Requested", sk = "";

              SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
              SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
              Date now = new Date();
              String dt = sdfDate.format(now) + "   " + sdfTime.format(now);

              String query1 = "SELECT * FROM cloudserver WHERE fname='" + fname + "' AND downer='" + owner + "'";
              Statement st1 = connection.createStatement();
              ResultSet rs1 = st1.executeQuery(query1);

              if (rs1.next()) {
                String duplcheck = rs1.getString(10);
                if (duplcheck.equalsIgnoreCase("Verified") || duplcheck.equalsIgnoreCase("Shared")) {
                  String query = "SELECT * FROM request WHERE user='" + uname + "' AND fname='" + fname + "' AND owner='" + owner + "'";
                  Statement st = connection.createStatement();
                  ResultSet rs = st.executeQuery(query);

                  if (rs.next()) {
                    sk = rs.getString(5);
                    if (sk.equalsIgnoreCase("Requested")) {
          %>
                      <h2 class="style31">Request Already Sent To Data Owner!</h2>
                      <p class="style28"><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
          <%
                    } else if (sk.equalsIgnoreCase("No")) {
                      String query3 = "UPDATE request SET secretkey='Requested' WHERE user='" + uname + "' AND owner='" + owner + "' AND fname='" + fname + "'";
                      connection.createStatement().executeUpdate(query3);
          %>
                      <h2 class="style31">Request Sent To The AS!</h2>
                      <p class="style28"><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
          <%
                    } else {
          %>
                      <h2 class="style31">Request Already Sent To AS!</h2>
                      <p class="style28"><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
          <%
                    }
                  } else {
                    String query4 = "INSERT INTO request(user, owner, fname, secretkey, decryptkey) VALUES('" + uname + "','" + owner + "','" + fname + "','Requested','No')";
                    connection.createStatement().executeUpdate(query4);
          %>
                    <h2 class="style31">Request Sent To The AS!</h2>
                    <p class="style28"><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
          <%
                  }
                } else {
          %>
                  <h2 class="style31">Please Wait For Cloud To Verify File!</h2>
                  <p class="style28"><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
          <%
                }
              } else {
          %>
                <h2 class="style31">File Doesn't Exist / File Is Not Verified By Cloud!</h2>
                <p class="style28"><a href="EU_SecretKey.jsp" class="style3">Back</a></p>
          <%
              }
              connection.close();
            } catch (Exception e) {
              out.println(e.getMessage());
            }
          %>
        </div>
      </div>

      <div class="sidebar">
        <div class="gadget">
          <h2 class="star" style="color:black;">Menu</h2>
          <ul class="sb_menu">
            <li><a href="EU_Main.jsp" style="color:white;">Home</a></li>
            <li><a href="EU_Login.jsp" style="color:white;">Logout</a></li>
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
