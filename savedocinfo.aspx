<%@ Page Title="" Language="C#" MasterPageFile="~/headofweb.Master" AutoEventWireup="true" CodeBehind="savedocinfo.aspx.cs" Inherits="hospital.savedocinfo" %>
<%@ Import Namespace= "System.Data.SqlClient" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%

        string a, b, c;
        a = Request.Params["x1"];
        b = Request.Params["x2"];
        c = Request.Params["x3"];

         string path = "Data Source=DESKTOP-BF2C31F\\SQLEXPRESS;initial catalog=hospital;trusted_connection=true;";
         SqlConnection con = new SqlConnection(path);
         con.Open();
        SqlCommand cmd = new SqlCommand("insert into doctor values('"+a+"','"+b+"','"+c+"','doctor@123')",con);
        int x=cmd.ExecuteNonQuery();
       %> <center><%
        Response.Write("Dr. "+a+" wellcome to our hospital");
        %>   <center><%
        








        %>
</asp:Content>
