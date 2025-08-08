<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@page import ="java.util.*"%>
<%@page import ="java.sql.*"%>
<%@page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream" %>
<%@ page import ="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page import ="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>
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
<!--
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
      background-color: #000;
      color: white;
    }

    td {
      font-weight: bold;
      color: white;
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
			
			<li><button onclick="location.href='DO_Main.jsp'">Data Owner</button></li>
        <li><button onclick="location.href='DO_Login.jsp'">Logout</button></li>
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
          <h2>Recover Unsafe Files </h2>
            <p>&nbsp;</p>
					<table width="622" border="1.5" style="border-collapse:collapse" cellpadding="0" cellspacing="0"  align="center">
					  <tr>
                <td width="44" height="30" bgcolor="#741b47"><div align="center" class="style21 style24"><strong> ID </strong></div></td>
                <td width="109" bgcolor="#741b47"><div align="center" class="style25">File Name </div></td>
                <td width="279" bgcolor="#741b47"><div align="center" class="style25">Digital Sign </div></td>
                <td width="180" bgcolor="#741b47"><div align="center" class="style25">Audit Status </div></td>
              </tr>
              <%	  
			  
			  
	String s1="",s2="",s3="",s4="",s5="",s6="",s7="",s8,s9="",s10,s11,s12,s13;
	int i=0,j=0,k=0;
try 
	{				
				String dname=(String)application.getAttribute("doname");
				String query1="Select *from audit_log where owner='"+dname+"' "; 
				Statement st1=connection.createStatement();
				ResultSet rs1=st1.executeQuery(query1);
				while ( rs1.next() )
				{
					j=rs1.getInt(1);
					s6=rs1.getString(2);
					s7=rs1.getString(3);
					s8=rs1.getString(4);
					s9=rs1.getString(5);
					
					if (s9.equalsIgnoreCase("Not Safe"))
					{
						%>
						<tr>
						<td height="28"><div align="center" class="style23"><%=j%></div></td>
						<td><div align="center" class="style23"><%=s6%></div></td>
						<td><div align="center" class="style23"><%=s8%></div></td>
						<td><div align="center"><span class="style23">File Is Not Safe  </span>    <a href="DO_FileRecover.jsp?fname=<%=s6%>">
						  <input name="" type="button" value="Recover" />
						</a></div></td>
						</tr>
						<%
					}
					else
					{
						%><h2>No Files !</h2><%
					}
			  
				}
	connection.close();
	}
	catch(Exception e)
	{
	out.println(e.getMessage());
	}
%>
          </table>
            
			<p align="right"><a href="DO_ViewFiles.jsp" style="margin-right: 100px; font-size: 16px; color: black;">Back</a></p>
            <div class="article"></div>
        </div>
      </div>
      <div class="sidebar">
        <div class="searchform">
          <form id="formsearch" name="formsearch" method="post" action="#">
            <input name="button_search" src="images/search_btn.gif" class="button_search" type="image" />
            <span>
            <input name="editbox_search" class="editbox_search" id="editbox_search" maxlength="80" value="Search" type="text" />
            </span>
          </form>
          <div class="clr"></div>
        </div>
        <div class="gadget">
          <h2 class="star">Menu</h2>
          <ul class="sb_menu">
            <li><a href="DO_Main.jsp">Home</a></li>
            <li><a href="DO_Login.jsp">Logout</a></li>
          </ul>
        </div>
        <div class="gadget">
          <h2 class="star">&nbsp;</h2>
        </div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="footer"></div>
</div>
<div align=center></div>
</body>
</html>
