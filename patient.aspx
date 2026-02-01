<%@ Page Title="" Language="C#" MasterPageFile="~/headofweb.Master" AutoEventWireup="true" CodeBehind="patient.aspx.cs" Inherits="hospital.patient" %>
<%@ Import Namespace = "System.Data.SqlClient" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        *{
            margin:0px;
            padding:0px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<br />   <center> <div class="x rounded" style="width:400px;border:groove;padding:8px;"> 
<h2 class="text-monospace" style="font-size:20px;">Patient Appoitment Form</h2>
<form action="savepatientinfo.aspx" method="post" >
     <input class="form-control" type="text" name="t1" value="" placeholder="Enter Name :" /> <br /> 
     <input class="form-control" type="text" name="t2" value="" placeholder="Enter Email :" /> <br /> 
     <input class="form-control" type="text" name="t3" value="" placeholder="Enter Phone :" /> <br /> 
     <input class="form-control" type="date" name="t4" value="" placeholder="Enter Date:" /> <br /> 
     <input class="form-control" type="time" name="t5" value="" placeholder="Enter Time:"/> <br /> 
    <select style="margin:0 0 12px 0;" class="form-control" name="t6" >
          <option ><%Response.Write("Select Your Doctor"); %></option>
        <%

            string path = "Data Source=DESKTOP-BF2C31F\\SQLEXPRESS;initial catalog=hospital;trusted_connection=true;";
            SqlConnection con = new SqlConnection(path);
            con.Open();

            SqlCommand cmd = new SqlCommand("select dname from doctor", con);
            SqlDataReader br = cmd.ExecuteReader();
            while(br.Read())
            {
        %>
        <option value="<%Response.Write(br["dname"]); %>"><%Response.Write(br["dname"]); %></option>
        
        <%
            }

        %>
    </select>
    <input class="form-control" type="text" name="t7" value="" placeholder="Enter Dis :" /> 
     <button class="btn btn-success" style="margin:10px;">submit</button>
</form>
</div></center><br /> 
</asp:Content>
