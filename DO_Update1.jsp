<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" 
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*, java.security.Key, javax.crypto.Cipher, javax.crypto.spec.SecretKeySpec, org.bouncycastle.util.encoders.Base64" %>
<%@ page import="java.sql.*, java.io.*, java.math.BigInteger, java.security.MessageDigest" %>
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

textarea {
  width: 100%;
  height: 200px;
}

input[type="file"], input[type="text"], textarea {
  width: 95%;
  padding: 5px;
  border: 1px solid #ccc;
  border-radius: 5px;
}

input[type="submit"] {
  background-color: #741b47;
  color: white;
  border: none;
  padding: 10px 20px;
  font-size: 14px;
  border-radius: 5px;
  cursor: pointer;
  transition: background-color 0.3s;
}

input[type="submit"]:hover {
  background-color: #000;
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
          <h2>Update Files</h2>
          <%
          try {
            int uid = Integer.parseInt(request.getParameter("usid"));
            String keys = "ef50a0ef2c3e3a5f";
            String filen = request.getParameter("fname");

            String quey1 = "select * from cloudserver where id='" + uid + "'";
            Statement st1 = connection.createStatement();
            ResultSet rs4 = st1.executeQuery(quey1);

            while (rs4.next()) {
              String ct = rs4.getString(3);
              String trapdoor = rs4.getString(4);

              byte[] keyValue1 = keys.getBytes();
              Key key1 = new SecretKeySpec(keyValue1, "AES");
              Cipher c1 = Cipher.getInstance("AES");
              c1.init(Cipher.DECRYPT_MODE, key1);
              String fn = new String(Base64.decode(ct.getBytes()));

              String decryptedValue = "";
              if (trapdoor.equalsIgnoreCase("Shared")) {
                String quey = "select * from cloudserver where fname='" + fn + "'";
                Statement st = connection.createStatement();
                ResultSet rs = st.executeQuery(quey);
                if (rs.next()) {
                  String ct1 = rs.getString(3);
                  decryptedValue = new String(Base64.decode(ct1.getBytes()));
                }
              } else {
                decryptedValue = new String(Base64.decode(ct.getBytes()));
              }
          %>
          <form action="DO_Update2.jsp?usid=<%=uid%>" method="post">
            <table>
              <tr>
                <th colspan="2">Update File Details</th>
              </tr>
              <tr>
                <td>Select File:</td>
                <td><input type="file" name="t42" id="file" onchange="loadFileAsText()" /></td>
              </tr>
              <tr>
                <td>File Name:</td>
                <td><input type="text" name="fname" value="<%=filen%>" /></td>
              </tr>
              <tr>
                <td colspan="2">
                  <textarea name="text" id="textarea" rows="15" cols="50"><%=decryptedValue%></textarea>
                </td>
              </tr>
              <tr>
                <td colspan="2">
                  <input type="submit" name="Submit" value="Update" />
                </td>
              </tr>
            </table>
          </form>
          <%
            }
          } catch(Exception e) {
            out.println("Error: " + e.getMessage());
          }
          %>
          <p style="text-align: right;"><a href="DO_Main.jsp">Back</a></p>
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
</body>
</html>
