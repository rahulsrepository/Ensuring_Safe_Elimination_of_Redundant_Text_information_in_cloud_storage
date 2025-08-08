<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ page import="java.util.*, java.sql.*, java.security.Key, javax.crypto.Cipher, javax.crypto.spec.SecretKeySpec, org.bouncycastle.util.encoders.Base64" %>
<%@ page import="java.io.*, java.math.BigInteger, java.security.MessageDigest" %>
<%@ include file="connect.jsp" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>Data Owner</title>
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

    /* Reset and style buttons and links */
    button, .btn-view, .menu_nav_resize ul li a, .menu_nav_resize ul li button {
      appearance: none;
      -webkit-appearance: none;
      -moz-appearance: none;
      background-color: #741b47 !important;
      color: white !important;
      border: none;
      padding: 10px 0;
      width: 200px;
      font-size: 16px;
      border-radius: 5px;
      cursor: pointer;
      transition: background-color 0.3s;
      text-align: center;
      text-decoration: none;
      display: inline-block;
      outline: none;
    }

    button:hover, .btn-view:hover, .menu_nav_resize ul li a:hover, .menu_nav_resize ul li button:hover {
      background-color: #000 !important;
    }

    .header_resize {
      background-image: url('images/banner1.svg');
      background-size: cover;
      width: 1400px;
      padding: 20px;
      background-repeat: no-repeat;
      background-position: center;
    }

    .header_resize h1 {
      font-size: 36px;
      color: #000;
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
      text-align: center;
    }

    th {
      background-color: #741b47;
      color: white;
    }

    td {
      font-weight: bold;
      color: #741b47;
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
      color: white;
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

    .btn-view {
      width: 150px;
      font-size: 14px;
    }
  </style>
</head>
<body>
<div class="main">
  <div class="menu_nav">
    <div class="menu_nav_resize">
      <ul>
        <li><a href="DO_Main.jsp">Data Owner</a></li>
        <li><a href="DO_Login.jsp">Logout</a></li>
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
          <h2>View Files</h2>
          <p style="text-align:center;">
            <a href="DO_AuditFiles.jsp" class="btn-view">Audit Files Status</a>
          </p>
          <table>
            <tr>
              <th>ID</th>
              <th>File Name</th>
              <th>Digital Signature</th>
              <th>View</th>
            </tr>
            <%
              int i = 0;
              try {
                String dname = (String)application.getAttribute("doname");
                String query = "SELECT * FROM cloudserver WHERE downer = '" + dname + "'";
                Statement st = connection.createStatement();
                ResultSet rs = st.executeQuery(query);

                while (rs.next()) {
                  i = rs.getInt(1);
                  String fname = rs.getString(2);
                  String digitalSign = rs.getString(4);
                  String encryptedDT = rs.getString(8);

                  String keys = "ef50a0ef2c3e3a5f";
                  byte[] keyValue = keys.getBytes();
                  Key key = new SecretKeySpec(keyValue, "AES");
                  Cipher c = Cipher.getInstance("AES");
                  c.init(Cipher.DECRYPT_MODE, key);
                  String dt1 = new String(Base64.decode(encryptedDT.getBytes()));
            %>
            <tr>
              <td><%=i%></td>
              <td><%=fname%></td>
              <td><%=digitalSign%></td>
              <td>
                <a href="DO_FileDetails.jsp?usid=<%=i%>">
                  <button class="btn-view">View More</button>
                </a>
              </td>
            </tr>
            <%
                }
                connection.close();
              } catch(Exception e) {
                out.println("Error: " + e.getMessage());
              }
            %>
          </table>
		  <p align="right"><a href="DO_Main.jsp" style="margin-right: 100px; font-size: 16px; color: black;">Back</a></p>
        </div>
      </div>

      <div class="sidebar">
        <div class="gadget">
          <h2 class="star" style="color:black;">Menu</h2>
          <ul class="sb_menu">
            <li><a href="DO_Main.jsp" style="color:white;">Home</a></li>
            <li><a href="DO_Login.jsp" style="color:white;">Logout</a></li>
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
