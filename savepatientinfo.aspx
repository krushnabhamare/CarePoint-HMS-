<%@ Import Namespace = "System.Data.SqlClient" %>
<%@ Page Title="" Language="C#" MasterPageFile="~/headofweb.Master" AutoEventWireup="true" CodeBehind="savepatientinfo.aspx.cs" Inherits="hospital.savepatientinfo" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<%

    string a, b, c, d, e, f,g;
    a = Request.Params["t1"];
    b = Request.Params["t2"];
    c = Request.Params["t3"];
    d = Request.Params["t4"];
    e = Request.Params["t5"];
    f = Request.Params["t6"];
    g = Request.Params["t7"];

    string path = "Data Source=DESKTOP-BF2C31F\\SQLEXPRESS;initial catalog=hospital;trusted_connection=true;";
    SqlConnection con = new SqlConnection(path);
    con.Open();

    SqlCommand cmd = new SqlCommand("insert into patient values('"+a+"','"+b+"','"+c+"','"+d+"','"+e+"','"+f+"','"+g+"')", con);
    int x=cmd.ExecuteNonQuery();

    Response.Write("Appoiment book successfull");


    %>
</asp:Content>
