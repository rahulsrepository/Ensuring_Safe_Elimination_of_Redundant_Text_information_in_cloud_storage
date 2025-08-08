<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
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
      display: block;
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
      color: #000;
      font-size: 36px;
    }

    h2 {
      text-align: center;
      color: #741b47;
    }

    form {
      margin: 0 auto;
      width: 70%;
    }

    table {
      width: 100%;
      margin: 20px auto;
      border-collapse: collapse;
      font-size: 14px;
    }

    th, td {
      border: 1px solid #ccc;
      padding: 12px;
      text-align: left;
    }

    td input[type="text"] {
      width: 90%;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 4px;
    }

    input[type="submit"] {
      background-color: #741b47;
      color: white;
      border: none;
      padding: 10px 20px;
      margin-right: 10px;
      font-size: 14px;
      border-radius: 5px;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
      background-color: #000;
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
  </style>
</head>
<body>
  <div class="main">
    <div class="menu_nav">
      <div class="menu_nav_resize">
        <ul>
          <li><a href="EU_Login.jsp">End User Client</a></li>
          <li><a href="EU_Login.jsp">Logout</a></li>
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
            <h2>Download File</h2>
            <form action="EU_Download1.jsp" method="post" id="form1">
              <table>
                <tr>
                  <td><strong>Enter File Name:</strong></td>
                  <td><input required="required" name="t1" type="text" /></td>
                </tr>
                <tr>
                  <td><strong>Trapdoor:</strong></td>
                  <td><input name="t12" type="text" /></td>
                </tr>
                <tr>
                  <td><strong>Decrypt Key:</strong></td>
                  <td><input name="t13" type="text" /></td>
                </tr>
                <tr>
                  <td><strong>Secret Key:</strong></td>
                  <td><input name="t132" type="text" /></td>
                </tr>
                <tr>
                  <td colspan="2" style="text-align: center;">
                    <input type="submit" name="Submit" value="Req Keys" />
                    <input type="submit" name="Submit2" value="Download" />
                  </td>
                </tr>
              </table>
            </form>
            <p align="right"><a href="EU_Main.jsp" style="margin-right: 100px; font-size: 16px; color: black;">Back</a></p>
          </div>
        </div>

        <div class="sidebar">
          <div class="gadget">
            <h2 class="star" style="color:black;">Menu</h2>
            <ul class="sb_menu">
              <li><a href="EU_Main.jsp" style="color:white;">Home</a></li>
              <li><a href="EU_ViewFiles.jsp" style="color:white;">View Files</a></li>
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
