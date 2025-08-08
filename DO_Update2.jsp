<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" 
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*, java.security.Key, java.security.KeyPair, java.security.KeyPairGenerator, java.security.MessageDigest, java.math.BigInteger, java.text.SimpleDateFormat, java.util.Date, java.io.*, javax.crypto.Cipher, javax.crypto.spec.SecretKeySpec, org.bouncycastle.util.encoders.Base64, java.sql.*" %>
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

.menu_nav_resize ul li a,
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
  text-decoration: none;
  display: inline-block;
}

.menu_nav_resize ul li a:hover,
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
</style>

<script language="javascript" type="text/javascript">
function loadFileAsText() {
  var fileToLoad = document.getElementById("file").files[0];
  var fileReader = new FileReader();
  fileReader.onload = function(fileLoadedEvent) {
    var textFromFileLoaded = fileLoadedEvent.target.result;
    document.getElementById("textarea").value = textFromFileLoaded;
  };
  fileReader.readAsText(fileToLoad, "UTF-8");
}
</script>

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
          <h2>Update Files</h2>
          <p>
<%
try {
  String keys = "ef50a0ef2c3e3a5f";
  int uid = Integer.parseInt(request.getParameter("usid"));
  String cont = request.getParameter("text");
  String dname = (String)application.getAttribute("doname");
  String file = request.getParameter("fname");

  byte[] keyValue = keys.getBytes();
  Key key = new SecretKeySpec(keyValue, "AES");
  Cipher c = Cipher.getInstance("AES");
  c.init(Cipher.ENCRYPT_MODE, key);
  String encryptedValue = new String(Base64.encode(cont.getBytes()));

  SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
  SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
  Date now = new Date();
  String strDate = sdfDate.format(now);
  String strTime = sdfTime.format(now);
  String dt = strDate + "   " + strTime;

  String quey1 = "select * from cloudserver where id='" + uid + "'"; 
  Statement st1 = connection.createStatement();
  ResultSet rs4 = st1.executeQuery(quey1);

  if (rs4.next()) {  
    String ct = rs4.getString(3);
    String trapdoor = rs4.getString(4);

    if (trapdoor.equalsIgnoreCase("Shared")) {
      byte[] keyValue1 = keys.getBytes();
      Key key1 = new SecretKeySpec(keyValue1, "AES");
      Cipher c1 = Cipher.getInstance("AES");
      c1.init(Cipher.DECRYPT_MODE, key1);
      String fn = new String(Base64.decode(ct.getBytes()));

      String quey = "select * from cloudserver where fname='" + fn + "'"; 
      Statement st = connection.createStatement();
      ResultSet rs = st.executeQuery(quey);

      if (rs.next()) {
        String task = "Update";
        Statement st3 = connection.createStatement();
        st3.executeUpdate("insert into transaction(user,fname,task,dt) values('" + dname + "','" + file + "','" + task + "','" + dt + "')");

%>
          <h2 class="style7">File Updated Successfully !!!</h2>
<%
        Statement st5 = connection.createStatement();
        st5.executeUpdate("update cloudserver set ct='" + encryptedValue + "' where fname='" + fn + "'");
      }
    } else {
      String task = "Update";
      Statement st3 = connection.createStatement();
      st3.executeUpdate("insert into transaction(user,fname,task,dt) values('" + dname + "','" + file + "','" + task + "','" + dt + "')");

%>
          <h2 class="style7">File Updated Successfully !!!</h2>
<%
      Statement st5 = connection.createStatement();
      st5.executeUpdate("update cloudserver set ct='" + encryptedValue + "' where id='" + uid + "'");
    }
  }

} catch(Exception e) {
  out.println(e.getMessage());
}
%>
          </p>
          <p align="right"><a href="DO_Main.jsp">Back</a></p>
        </div>
      </div>

      <div class="sidebar">
        <div class="gadget">
          <h2 class="star">Menu</h2>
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
</body>
</html>
