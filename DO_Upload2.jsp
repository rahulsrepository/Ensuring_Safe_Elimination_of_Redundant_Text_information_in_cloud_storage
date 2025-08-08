<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" 
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@page import ="java.util.*"%>
<%@ include file="connect.jsp" %>
<%@page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream" %>
<%@ page import ="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page import ="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>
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

  h1 {
    font-size: 36px;
    color: #000;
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

  .sb_menu li a {
    color: white;
    text-decoration: none;
    font-size: 16px;
    display: block;
    margin-bottom: 8px;
  }

  .sb_menu li a:hover {
    text-decoration: underline;
  }

  .article p {
    color: #000;
  }
</style>
<script language="javascript" type='text/javascript'>
function loadFileAsText() {
  var fileToLoad = document.getElementById("fileupload").files[0];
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
        <li><button onclick="location.href='DO_Main.jsp'">Data Owner</button></li>
        <li><button onclick="location.href='DO_Login.jsp'">Logout</button></li>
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
          <h2><span>Select File To Upload</span></h2>
          <p>
          <%
            try {
              long stime = System.currentTimeMillis();
              String file = request.getParameter("t422");
              String keys = request.getParameter("tt23");
              String cont = request.getParameter("text2");
              String mac = request.getParameter("t4");
              String status = request.getParameter("status");
              String dname = (String) application.getAttribute("doname");

              SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
              SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
              Date now = new Date();
              String strDate = sdfDate.format(now);
              String strTime = sdfTime.format(now);
              String dt = strDate + "   " + strTime;

              byte[] keyValue = keys.getBytes();
              Key key = new SecretKeySpec(keyValue, "AES");
              Cipher c = Cipher.getInstance("AES");
              c.init(Cipher.ENCRYPT_MODE, key);
              String dt1 = new String(Base64.encode(dt.getBytes()));

              KeyPairGenerator kg = KeyPairGenerator.getInstance("RSA");
              Cipher encoder = Cipher.getInstance("RSA");
              KeyPair kp = kg.generateKeyPair();
              Key pubKey = kp.getPublic();
              byte[] pub = pubKey.getEncoded();
              String pk = String.valueOf(pub);

              String rank = "0";
              Statement st = connection.createStatement();
              String task = "Upload";

              st.executeUpdate("insert into transaction(user,fname,task,dt) values('" + dname + "','" + file + "','" + task + "','" + dt + "')");
              st.executeUpdate("insert into encryptkey(downer,fname,enkey,dt) values ('" + dname + "','" + file + "','" + keys + "','" + dt + "')");
              st.executeUpdate("insert into cloudserver(fname,ct,trapdoor,sk,rank,dt,downer,enckey,dupli_check) values ('" + file + "','" + cont + "','" + mac + "','" + pk + "','" + rank + "','" + dt1 + "','" + dname + "','" + keys + "','" + status + "')");
              st.executeUpdate("insert into ownerfiles(fname,ct,trapdoor,sk,rank,dt,downer,enckey) values ('" + file + "','" + cont + "','" + mac + "','" + pk + "','" + rank + "','" + dt1 + "','" + dname + "','" + keys + "')");

              long etime = System.currentTimeMillis();
              long ttime = etime - stime;
              long tpt = ((cont.length()) / ttime) * 1024;
              Statement st1 = connection.createStatement();
              st1.executeUpdate("insert into results values ('" + file + "','" + ttime + "','" + tpt + "')");
          %>
          <h3>File Uploaded Successfully!</h3>
         
		  <p align="right"><a href="DO_Main.jsp" style="margin-right: 100px; font-size: 16px; color: black;">Back</a></p>
          <%
            connection.close();
          } catch (Exception e) {
            out.println(e.getMessage());
          }
          %>
        </div>
      </div>
      <div class="sidebar">
        <div class="info-container">
          <h2>Menu</h2>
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
