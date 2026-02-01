<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="deletePdata.aspx.cs" Inherits="hospital.deletePdata" %>
<%@ import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
  <%
      string a = Request.Params["x"];
      string path="Data Source=DESKTOP-BF2C31F\\SQLEXPRESS;initial catalog=hospital;trusted_connection=true;";
      SqlConnection con = new SqlConnection(path);
      con.Open();

      SqlCommand cmd = new SqlCommand("delete from patient where pid='" + a +"'",con);
      SqlDataReader br = cmd.ExecuteReader();
      Response.Redirect("Viewpatitent .aspx");
      %>
</body>
</html>
