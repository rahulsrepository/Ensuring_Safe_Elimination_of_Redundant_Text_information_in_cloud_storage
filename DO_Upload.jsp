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
      text-align: center;
      transition: background-color 0.3s;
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
      color: #000;
      font-size: 36px;
    }

    .style3 {
      color: #741b47;
      font-weight: bold;
    }

    label {
      font-size: 16px;
      color: #000;
    }

    .box, textarea {
      width: 300px;
      padding: 8px;
      border: 1px solid #ccc;
      border-radius: 5px;
      font-size: 14px;
    }

    textarea {
      width: 500px;
      height: 200px;
    }

    .LOGIN {
      padding: 8px 20px;
      font-size: 14px;
      border: none;
      border-radius: 5px;
      background-color: #741b47;
      color: white;
      cursor: pointer;
      margin-top: 10px;
    }

    .LOGIN:hover {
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
      font-size: 16px;
      text-decoration: none;
    }

    .sb_menu li a:hover {
      text-decoration: underline;
    }
  </style>

  <script language="javascript" type="text/javascript">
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
            <h2><span class="style3">Select File To Upload</span></h2>
            <form id="form1" method="post" action="DO_Upload1.jsp">
              <label for="fileupload">Select File:</label><br />
              <input required="required" type="file" name="t42" id="fileupload" onchange="loadFileAsText();" class="box" /><br /><br />

              <label for="tt">Encrypt Key:</label><br />
              <input required="required" name="tt2" value="<%=application.getAttribute("enkey")%>" type="text" id="tt" class="box" /><br /><br />

              <label for="t42">File Name:</label><br />
              <input required="required" name="tt" type="text" id="t42" class="box" /><br /><br />

              <label for="textarea">File Content:</label><br />
              <textarea name="text" id="textarea"></textarea><br /><br />

              <input type="submit" name="Submit" value="Encrypt" class="LOGIN" />
            </form>
            <p align="right"><a href="DO_Main.jsp" style="font-size: 16px; margin-right: 100px; color: black;">Back</a></p>
          </div>
        </div>

        <div class="sidebar">
          <div class="info-container">
            <h2>Data Owner Menu</h2>
            <ul class="sb_menu">
              <li><a href="DO_Main.jsp" style="color:white;">Home</a></li>
              <li><a href="DO_Uplo.jsp" style="color:white;">Upload</a></li>
              <li><a href="DO_Update.jsp" style="color:white;">Update</a></li>
              <li><a href="DO_Delete.jsp" style="color:white;">Delete</a></li>
              <li><a href="DO_ViewFiles.jsp" style="color:white;">View Files</a></li>
              <li><a href="DO_AuditData.jsp" style="color:white;">Audit File</a></li>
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
