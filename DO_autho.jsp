<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" 
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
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
    }

    .main {
      background-color: white;
    }

    .style4 {
      color: #28ADBE;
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

    /* Updated button styling from Code 1 */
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

    .gadget h2,
    .searchform {
      margin-bottom: 15px;
    }

    h1 {
      color: #000;
      font-size: 36px;
    }
  </style>
</head>
<body>
  <div class="main">
    <div class="menu_nav">
      <div class="menu_nav_resize">
        <ul>
          <li><button onclick="location.href='DO_autho.jsp'">Data Owner</button></li>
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
            <h2><span>Welcome <%=application.getAttribute("doname")%></span></h2>
            <h3>You Are <span class="style4">Not Authorized..</span> Please Wait For Authorization !! </h3>
          </div>
        </div>

        <div class="sidebar">
          <div class="info-container">
            <div class="searchform">
              <div class="clr"></div>
            </div>
            <div class="gadget">
              <h2 class="star">Menu</h2>
              <ul class="sb_menu">
                <li><a href="DO_autho.jsp" style="color:#fff; font-size: 16px;">Home</a></li>
                <li><a href="DO_Login.jsp" style="color:#fff; font-size: 16px;">Logout</a></li>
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
