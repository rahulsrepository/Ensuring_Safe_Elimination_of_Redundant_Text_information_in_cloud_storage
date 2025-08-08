<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" 
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <title>End User Client Main</title>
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

    .style4 {
      font-size: 36px;
      color: #000;
    }

    .style3 {
      color: #741b47;
      font-weight: bold;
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
      margin-top: 50px;
      margin-left: 100px;
      width: 250px;
    }

    .info-container h2 {
      color: black;
      font-size: 20px;
      margin-bottom: 15px;
    }

    .info-container ul li a {
      color: white;
      font-size: 16px;
      text-decoration: none;
    }

    .info-container ul li a:hover {
      text-decoration: underline;
    }

    .article p {
      color: #000;
    }
  </style>
</head>
<body>
  <div class="main">
    <div class="menu_nav">
      <div class="menu_nav_resize">
        <ul>
          <li><button onclick="location.href='EU_Main.jsp'">End User Client</button></li>
          <li><button onclick="location.href='EU_Login.jsp'">Logout</button></li>
        </ul>
      </div>
      <div class="clr"></div>
    </div>

    <div class="header">
      <div class="header_resize">
        <div class="logo">
          <h1 class="style4">DEDUCT A Secure Deduplication of Textual Data in Cloud Environments</h1>
        </div>
      </div>
    </div>

    <div class="content">
      <div class="content_resize">
        <div class="mainbar">
          <div class="article">
            <h2><span class="style3">Welcome::</span> <%= application.getAttribute("uname") %></h2>
            <p><img src="images/Banner.png" width="614" height="240" /></p>
            <p align="justify">
              The exponential growth of textual data in Vision-and-Language Navigation tasks poses
              significant challenges for data management in large-scale storage systems. Data deduplication has emerged
              as a practical strategy for data reduction in large-scale storage systems; however, it has also raised security
              concerns. This paper introduces DEDUCT, an innovative data deduplication method for textual data.
              DEDUCT employs a hybrid approach that combines cloud-side and client-side deduplication mechanisms
              to achieve high compression rates while maintaining data security. DEDUCT’s lightweight preprocessing
              and client-side deduplication make it suitable for resource-constrained devices like IoT devices. It has
              also been designed to resist side-channel attacks. Experimental evaluations on the Touchdown dataset,
              consisting of human-written navigation instructions for routes, demonstrate the effectiveness of DEDUCT.
              It achieves compression rates of nearly 66%, significantly reducing storage requirements while preserving
              the confidentiality of textual data. This substantial reduction in storage demands can lead to significant cost
              savings and improved efficiency in large-scale data management systems.
            </p>
          </div>
        </div>

        <div class="sidebar">
          <div class="info-container">
            <h2>End User Client Menu</h2>
            <ul class="sb_menu">
              <li><a href="EU_Main.jsp">Home</a></li>
              <li><a href="EU_Search.jsp">Search Files</a></li>
              <li><a href="EU_ViewFiles.jsp">View Files</a></li>
              <li><a href="EU_Download.jsp">Download Files</a></li>
              <li><a href="EU_SecretKey.jsp">Request Secret Key</a></li>
              <li><a href="EU_DecryptKey.jsp">Request Decrypt Key</a></li>
              <li><a href="EU_Login.jsp">Logout</a></li>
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
