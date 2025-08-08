<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.*, java.security.*, javax.crypto.*, javax.crypto.spec.SecretKeySpec, org.bouncycastle.util.encoders.Base64" %>
<%@ page import="java.sql.*, java.math.BigInteger, java.io.*" %>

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

    .menu_nav_resize ul li a {
      background-color: #741b47;
      margin-top: 20px;
      border: none;
      color: white;
      padding: 10px 0;
      width: 200px;
      font-size: 16px;
      border-radius: 5px;
      cursor: pointer;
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

    h1 {
      font-size: 36px;
      color: #000;
    }

    .style17 {
      font-size: 16px;
      color: #FF0000;
    }

    .style18 {
      color: #CC3300;
    }

    .style13 {
      font-size: 14px;
      color: #504b4b;
    }

    input[type="text"], textarea {
      width: 100%;
      padding: 10px;
      border: 1px solid #ccc;
      border-radius: 4px;
      box-sizing: border-box;
      font-size: 14px;
    }

    input[type="submit"] {
      background-color: #741b47;
      border: none;
      color: white;
      padding: 10px 20px;
      font-size: 16px;
      border-radius: 5px;
      cursor: pointer;
      margin-top: 15px;
    }

    input[type="submit"]:hover {
      background-color: #000;
    }

    .gadget {
      background-color: #c7a3b5;
      padding: 20px;
      border-radius: 8px;
      width: 300px;
      margin-top: 50px;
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
        <li><a href="DO_Main.jsp">Data Owner</a></li>
        <li><a href="DO_Login.jsp">Logout</a></li>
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
          <h2>Select File To Upload</h2>
          <p>
<%
try {
  String filename = request.getParameter("t42");
  String file = request.getParameter("tt");
  String keys = request.getParameter("tt2");
  String cont = request.getParameter("text");

  application.setAttribute("file1", file);
  String dname = (String) application.getAttribute("doname");

  byte[] keyValue = keys.getBytes();
  Key key = new SecretKeySpec(keyValue, "AES");
  Cipher c = Cipher.getInstance("AES");
  c.init(Cipher.ENCRYPT_MODE, key);
  String encryptedValue = new String(Base64.encode(cont.getBytes()));

  String namefile = request.getRealPath("file");
  PrintStream p = new PrintStream(new FileOutputStream(namefile + "/"));
  p.print(cont);
  String h1 = "";
  MessageDigest md = MessageDigest.getInstance("SHA1");
  FileInputStream fis11 = new FileInputStream(namefile + "/");
  DigestInputStream dis1 = new DigestInputStream(fis11, md);
  BufferedInputStream bis1 = new BufferedInputStream(dis1);
  while (bis1.read() != -1) {}
  BigInteger bi1 = new BigInteger(md.digest());
  h1 = bi1.toString(16);

  Statement st = connection.createStatement();
  ResultSet rs = st.executeQuery("SELECT * FROM cloudserver WHERE fname='" + file + "'");
  if (rs.next()) {
%>
  <h3 class="style17">Cloud Response:</h3>
  <h3>A File With Same Name Exists Already or Deduplication Found!</h3>
  <p class="style17"><em><strong>Key-In Different File Name To Continue</strong></em></p>
  <a href="DO_Upload.jsp">Back</a>
<%
  } else {
    ResultSet rs1 = st.executeQuery("SELECT * FROM cloudserver WHERE trapdoor='" + h1 + "'");
    if (rs1.next()) {
      String owner = rs1.getString(8);
      String fi = rs1.getString(2);
      if (owner.equalsIgnoreCase(dname)) {
%>
  <h3 class="style17">Cloud Response:</h3>
  <h3>You Have Already Uploaded "<%= fi %>" With Same Contents!</h3>
  <a href="DO_Upload.jsp">Back</a>
<%
      } else {
%>
  <h3 class="style18">The File Uploaded By You Seems To Be Duplicate!</h3>
  <p>You Can Either <a href="DO_Share_dupli.jsp?org_f=<%=fi%>&dup_f=<%=file%>">Share</a> File With Original DataOwner (<%=owner%>) or <a href="DO_Upload.jsp">Cancel</a> Uploading</p>
  <form method="post" action="DO_Upload2.jsp">
    <input type="text" name="t422" value="<%= file %>" readonly /><br />
    <input type="text" name="tt23" value="<%= keys %>" required /><br />
    <textarea name="text2" rows="10" readonly><%= encryptedValue %></textarea><br />
    <input type="text" name="t4" value="<%= h1 %>" readonly />
    <input type="hidden" name="status" value="Duplicate" />
    <input type="submit" value="Continue Uploading Anyway" />
  </form>
  <a href="DO_Upload.jsp">Back</a>
<%
      }
    } else {
%>
  <form method="post" action="DO_Upload2.jsp">
    <input type="text" name="t422" value="<%= file %>" readonly /><br />
    <input type="text" name="tt23" value="<%= keys %>" required /><br />
    <textarea name="text2" rows="10" readonly><%= encryptedValue %></textarea><br />
    <input type="text" name="t4" value="<%= h1 %>" readonly />
    <input type="hidden" name="status" value="Verified" />
    <input type="submit" value="Upload" />
  </form>
  <a href="DO_Upload.jsp">Back</a>
<%
    }
  }
  connection.close();
} catch (Exception e) {
  out.println(e.getMessage());
}
%>
          </p>
        </div>
      </div>

      <div class="sidebar">
        <div class="gadget">
          <h2 class="star" style="color:black;">Menu</h2>
          <ul class="sb_menu">
            <li><a href="DO_Main.jsp">Home</a></li>
            <li><a href="DO_Login.jsp">Logout</a></li>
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
