<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Doctordash.aspx.cs" Inherits="hospital.Doctordash" %>
<%if (Session["sp"] != null)
    {  %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
    /* Global Styles */
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: Arial, sans-serif;
    }
    body {
      display: flex;
      min-height: 100vh;
      background-color: #f4f4f4;
    }

    /* Sidebar */
    .sidebar {
      width: 220px;
      background-color: #2c3e50;
      color: white;
      display: flex;
      flex-direction: column;
      padding: 20px;
    }
    .sidebar h2 {
      text-align: center;
      margin-bottom: 30px;
    }
    .sidebar a {
      color: white;
      text-decoration: none;
      padding: 10px;
      margin: 5px 0;
      border-radius: 4px;
      transition: background 0.3s;
    }
    .sidebar a:hover {
      background-color: #34495e;
    }

    /* Main Content */
    .main-content {
      flex: 1;
      padding: 0px;
    }
    .header {
      font-size: 35px;
      margin-bottom: 20px;
    }

  .header1{
      height:24vh;
      background-color:#4e94c7;
      margin:0px;
     align-content:center;
     justify-items:center;
     color:white;
  }
  </style>
</head>
<body>
     <!-- Sidebar -->
  <div class="sidebar">
    <h2>Dashboard</h2>
    <a href="#">Home</a>
    <a href="Viewpatitent .aspx">View Patient</a>
    <a href="#">Reports</a>
    <a href="#">Settings</a>
    <a href="DrLogout.aspx">LogOut</a>
  </div>

  <!-- Main Content -->
  <div class="main-content">
      <div class="header1">
        <div class="header">Welcome to the Dashboard</div>
      </div>
   <p>Hello Doctor - <% Response.Write(Session["sp"]); %></p>
    </div>
 
</body>
</html>
 <%  }
     else {
        Response.Redirect("DrLogin.aspx");
     }
     %> 