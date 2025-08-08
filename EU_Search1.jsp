<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@page import="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.*"%>
<%@page import="java.sql.*"%>
<%@page import="java.security.Key,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec"%>
<%@page import="org.bouncycastle.util.encoders.Base64"%>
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

    .menu_nav_resize ul li a {
      background-color: #741b47;
      margin-top: 20px;
      border: none;
      color: white;
      padding: 10px 0;
      width: 200px;
      font-size: 16px;
      border-radius: 5px;
      display: inline-block;
      text-align: center;
      text-decoration: none;
      transition: background-color 0.3s;
    }

    .menu_nav_resize ul li a:hover {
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
  <div class="menu_nav">
    <div class="menu_nav_resize">
      <ul>
        <li><a href="EU_Main.jsp">End User Client</a></li>
        <li><a href="EU_Login.jsp">Logout</a></li>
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
          <h2>Search File</h2>
          <table>
            <tr>
              <th>File ID</th>
              <th>File Name</th>
              <th>Rank</th>
              <th>Download</th>
            </tr>
            <%
              String s2="", s3="", s4="", user=(String)application.getAttribute("uname");
              int i=0;
              try {
                String keyword = request.getParameter("t14");
                String keys = "ef50a0ef2c3e3a5f";

                SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
                SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
                Date now = new Date();
                String dt = sdfDate.format(now) + " " + sdfTime.format(now);

                byte[] keyValue = keys.getBytes();
                Key key = new SecretKeySpec(keyValue, "AES");
                Cipher c = Cipher.getInstance("AES");
                c.init(Cipher.ENCRYPT_MODE, key);
                String search = new String(Base64.encode(keyword.getBytes()));

                String q1 = "insert into transaction(user,fname,task,dt) values('"+user+"','"+keyword+"','Search','"+dt+"')";
                String q2 = "insert into search(user,keyword,dt) values('"+user+"','"+keyword+"','"+dt+"')";
                connection.createStatement().executeUpdate(q1);
                connection.createStatement().executeUpdate(q2);

                String found="NO";
                String query4="select * from cloudserver";
                ResultSet rs = connection.createStatement().executeQuery(query4);
                while(rs.next()) {
                  i = rs.getInt(1);
                  s2 = rs.getString(2);
                  s3 = rs.getString(3);
                  s4 = rs.getString(6);

                  c.init(Cipher.DECRYPT_MODE, key);
                  String decryptedValue = new String(Base64.decode(s3.getBytes()));

                  if(decryptedValue.contains(keyword) || s2.contains(keyword)) {
                    int updaterank = Integer.parseInt(s4) + 1;
                    String qUpdate = "update cloudserver set rank='"+updaterank+"' where fname='"+s2+"'";
                    connection.createStatement().executeUpdate(qUpdate);
                    found = "YES";
            %>
            <tr>
              <td><%=i%></td>
              <td><%=s2%></td>
              <td><%=s4%></td>
              <td><a href="EU_DownloadSearch.jsp?fname=<%=s2%>"><%=s2%></a></td>
            </tr>
            <%
                  }
                }
                if(found.equals("NO")) {
            %>
            <tr>
              <td colspan="4" style="color:purple; font-weight:bold;">No File Found !!!</td>
            </tr>
            <%
                }
                connection.close();
              } catch(Exception e) {
                out.println("Error: " + e.getMessage());
              }
            %>
          </table>
          <p align="right"><a href="EU_Main.jsp" style="margin-right: 100px; font-size: 16px; color: black;">Back</a></p>
        </div>
      </div>

      <div class="sidebar">
        <div class="gadget">
          <h2 class="star" style="color:black;">Menu</h2>
          <ul class="sb_menu">
            <li><a href="EU_Main.jsp" style="margin-left: 30px; color:white;">Home</a></li>
            <li><a href="EU_ViewFiles.jsp" style="margin-left: 30px; color:white;">View Files</a></li>
            <li><a href="EU_Login.jsp" style="margin-left: 30px; color:white;">Logout</a></li>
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
