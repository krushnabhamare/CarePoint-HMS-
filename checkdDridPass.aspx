<%@ Import Namespace = "System.Data.SqlClient" %>
<%@ Page Title="" Language="C#" MasterPageFile="~/headofweb.Master" AutoEventWireup="true" CodeBehind="checkdDridPass.aspx.cs" Inherits="hospital.checkdDridPass" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<%
    string x, y;
    x = Request.Params["p1"];
    y = Request.Params["p2"];

    string path = "Data Source=DESKTOP-BF2C31F\\SQLEXPRESS;initial catalog=hospital;trusted_connection=true;";
    SqlConnection con = new SqlConnection(path);
    con.Open();

    SqlCommand cmd = new SqlCommand("select * from doctor where dname='"+x+"' AND dpass='"+y+"'", con);
    SqlDataReader br = cmd.ExecuteReader();

    if (br.Read())
    {
        Session["sp"] = x;
        Response.Write("Login Successfull");
        Response.Redirect("Doctordash.aspx");
    }
    else
    {
        Response.Write("Login Fail");
        Response.Redirect("DrLogin.aspx");
    }




    %>



</asp:Content>
