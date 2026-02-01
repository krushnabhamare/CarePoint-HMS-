<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Viewpatitent .aspx.cs" Inherits="hospital.Viewpatitent" %>
<%@ Import Namespace= "System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.1.3/dist/css/bootstrap.min.css" integrity="sha384-MCw98/SFnGE8fJT3GXwEOngsV7Zt27NXFoaoApmYm81iuXoPkFOJwJ8ERdknLPMO" crossorigin="anonymous"/>
</head>
<body>
    <table class="table table-striped" >
        <thead class="thead-dark">
        <tr>
            <th>Patient id</th>
           <th>Patient Name</th>
           <th>Patient Email</th>
           <th>Patient phone</th>
            <th>Patient date</th>
           <th>Patient time</th>
           <th>Patient dis</th>
           <th>Action</th>
        </tr>
       </thead>
   
   <%

       string path="Data Source=DESKTOP-BF2C31F\\SQLEXPRESS;initial catalog=hospital;trusted_connection=true;";
       SqlConnection con = new SqlConnection(path);
       con.Open();

       SqlCommand cmd = new SqlCommand("select * from patient where pdocname='" + Session["sp"] +"'",con);
       SqlDataReader br = cmd.ExecuteReader();

       int n = 1;
       while (br.Read())
       {
           
         %><tr>
            <td><%Response.Write(n); %></td>
           <td><%Response.Write(br["pname"]); %></td>
           <td><%Response.Write(br["pemail"]); %></td>
           <td><%Response.Write(br["pphone"]); %></td>
           <td><%Response.Write(br["pdate"]);%></td>
           <td><%Response.Write(br["ptime"]); %></td>
           <td><%Response.Write(br["pdis"]); %></td>
           <td>
               <a href="editPdata.aspx?x=<%=br["pid"]%>" class="btn btn-outline-primary">Edit</a>
               <a href="deletePdata.aspx?x=<%=br["pid"]%>" class="btn btn-outline-danger">Delete</a>
           </td>
          
           </tr>
 
       <%  n++;  }%>
   
         </table>
</body>
</html>
  
 
  
  
  
  
