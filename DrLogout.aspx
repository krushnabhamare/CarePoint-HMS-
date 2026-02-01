<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DrLogout.aspx.cs" Inherits="hospital.DrLogout" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
   
        <div>
            <%
                Session["sp"] = null;
                Response.Redirect("DrLogin.aspx");

                %>
        </div>
    
</body>
</html>
