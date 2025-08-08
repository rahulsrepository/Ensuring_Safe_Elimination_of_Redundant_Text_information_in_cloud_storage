<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>End User Client Register</title>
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

    .info-container {
      background-color: #c7a3b5;
      border: 1px solid #ccc;
      padding: 30px;
      border-radius: 8px;
      margin-top: 100px;
      margin-left: 100px;
      width: 200px;
    }

    .box {
      width: 300px;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 5px;
      font-size: 14px;
    }

    .LOGIN, .RESET {
      padding: 8px 20px;
      font-size: 14px;
      border: none;
      border-radius: 5px;
      background-color: #741b47;
      color: white;
      cursor: pointer;
      margin-right: 10px;
    }

    .LOGIN:hover, .RESET:hover {
      background-color: #000;
    }

    h2 {
      color: #741b47;
    }

    label {
      font-size: 16px;
      color: #000;
    }
  </style>
</head>
<body>
  <div class="main">
    <div class="menu_nav">
      <div class="menu_nav_resize">
        <ul>
          <li><button onclick="location.href='index.html'">Home</button></li>
          <li><button onclick="location.href='DO_Login.jsp'">Data Owner</button></li>
          <li><button onclick="location.href='EU_Login.jsp'">End User Client</button></li>
          <li><button onclick="location.href='C_Login.jsp'">Cloud</button></li>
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
            <h2>End User Client Register</h2>
            <form action="EU_RegisterAuthentication.jsp" method="post" enctype="multipart/form-data">
              <label for="name">Data User Name (required):</label><br />
              <input id="name" name="userid" class="box" /><br /><br />

              <label for="password">Password (required):</label><br />
              <input type="password" id="password" name="pass" class="box" /><br /><br />

              <label for="email">Email Address (required):</label><br />
              <input id="email" name="email" class="box" /><br /><br />

              <label for="mobile">Mobile Number (required):</label><br />
              <input id="mobile" name="mobile" class="box" /><br /><br />

              <label for="address">Your Address:</label><br />
              <textarea name="address" cols="50" id="address" class="box"></textarea><br /><br />

              <label for="dob">Date of Birth (required):</label><br />
              <input id="dob" name="dob" class="box" /><br /><br />

              <label for="gender">Select Gender (required):</label><br />
              <select id="s1" name="gender" class="box">
                <option>-Select-</option>
                <option>Male</option>
                <option>Female</option>
              </select><br /><br />

              <label for="pincode">Enter Pincode (required):</label><br />
              <input id="pincode" name="pincode" class="box" /><br /><br />

              <label for="loc">Enter Location (required):</label><br />
              <input id="loc" name="location" class="box" /><br /><br />

              <label for="pic">Select Profile Picture (required):</label><br />
              <input type="file" id="pic" name="pic" class="box" /><br /><br />

              <input name="submit" type="submit" class="LOGIN" value="Register" />
              <input type="reset" class="RESET" value="Reset" />
            </form>
            <p align="right"><a href="EU_Login.jsp" style="font-size: 16px; margin-right: 100px; color: black;">Back</a></p>
          </div>
        </div>

        <!-- Sidebar -->
        <div class="sidebar">
          <div class="info-container">
            <div class="gadget">
              <h2 class="star">Menu</h2>
              <ul class="sb_menu">
                <li><a href="C_Login.jsp" style="color:#fff; font-size: 16px;">Cloud</a></li>
                <li><a href="EU_Login.jsp" style="color:#fff; font-size: 16px;">End User Client</a></li>
                <li><a href="DO_Login.jsp" style="color:#fff; font-size: 16px;">Data Owner</a></li>
              </ul>
            </div>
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
