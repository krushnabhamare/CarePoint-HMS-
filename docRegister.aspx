<%@ Page Title="" Language="C#" MasterPageFile="~/headofweb.Master" AutoEventWireup="true" CodeBehind="docRegister.aspx.cs" Inherits="hospital.docRegister" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .x{
            height:auto;
            width:400px;
            padding:10px;
            margin:20px;
            border:2px  groove  ;
        }
        .m{
            margin:5px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <center>     <div class="x rounded">
    <h5 >Doctor Registration Form</h5>
    <form action="savedocinfo.aspx" method="post">
        <input class="m form-control" type="text" name="x1" placeholder="Enter Dr. Name" value="" />
        <input  class="m form-control" type="text" name="x2" placeholder="Enter Dr. Email" value="" />
        <input   class="m form-control" type="text" name="x3" placeholder="Enter Dr. Education" value="" />
        <button  class="btn btn-success" type="submit" style="margin:5px">Submit</button>
    </form>
</div></center>
</asp:Content>
