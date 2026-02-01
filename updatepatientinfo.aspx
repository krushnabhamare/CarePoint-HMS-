<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="updatepatientinfo.aspx.cs" Inherits="hospital.updatepatientinfo" %>
<%@ import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <%  string a, b, c, d, e, f,g;
        a = Request.Params["tt"];
        b = Request.Params["t1"];
        c = Request.Params["t2"];
        d = Request.Params["t3"];
        e = Request.Params["t4"];
        f = Request.Params["t5"];
        g = Request.Params["t6"];
        string path="Data Source=DESKTOP-BF2C31F\\SQLEXPRESS;initial catalog=hospital;trusted_connection=true;";
        SqlConnection con = new SqlConnection(path);
        con.Open();
        SqlCommand cmd = new SqlCommand("update patient set pname='"+b+"', pemail='"+c+"', pphone='"+d+"' ,pdate='"+e+"' ,ptime='"+f+"', pdis='"+g+"' where pid='"+a+"'" , con);
        int x=cmd.ExecuteNonQuery();

       Response.Redirect("Viewpatitent .aspx");
        %>
</body>
</html>
