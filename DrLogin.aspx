<%@ Page Title="" Language="C#" MasterPageFile="~/headofweb.Master" AutoEventWireup="true" CodeBehind="DrLogin.aspx.cs" Inherits="hospital.DrLogin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .x{
            height:auto;
           width:350px;
            padding:6px;
            margin:17px;
            border:groove;
        }

        .m{
            margin:0 0 17px 0;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <center>  <div class="x rounded"> 
       <h4>Login Form</h4>
        <form action="checkdDridPass.aspx" method="post">
            <input class="m form-control"  type="text" name="p1" value="" placeholder="Enter Username" />
            <input  class="m form-control" type="text" name="p2" value="" placeholder="Enter Password" />
            <button class="m btn btn-success" type="submit">Login</button>


        </form>
    </div> 
   </center>  
</asp:Content>
