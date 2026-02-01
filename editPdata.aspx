<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="editPdata.aspx.cs" Inherits="hospital.editPdata" %>
<%@ import Namespace="System.Data.SqlClient" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.1.3/dist/css/bootstrap.min.css" integrity="sha384-MCw98/SFnGE8fJT3GXwEOngsV7Zt27NXFoaoApmYm81iuXoPkFOJwJ8ERdknLPMO" crossorigin="anonymous"/>

</head>

<body>
    <%
        string K = Request.Params["x"];
        string path="Data Source=DESKTOP-BF2C31F\\SQLEXPRESS;initial catalog=hospital;trusted_connection=true;";
        SqlConnection con = new SqlConnection(path);
        con.Open();

        SqlCommand cmd = new SqlCommand("select * from patient where pid='" + K +"'",con);
        SqlDataReader br = cmd.ExecuteReader();
        br.Read();

%>
    <center> <div class="x rounded" style="width:400px;border:groove;padding:8px;margin:50px;"> 
                <h2 class="text-monospace" style="font-size:20px;">Patient Appoitment Form</h2>
                <form action="updatepatientinfo.aspx" method="post" >
                <input class="form-control" type="hidden" name="tt"value="<%=br["pid"] %>" placeholder="Enter id :" /> <br /> 
                <input class="form-control" type="text" name="t1" value="<%=br["pname"] %>" placeholder="Enter Name :" /> <br /> 
                <input class="form-control" type="text" name="t2" value="<%=br["pemail"] %>" placeholder="Enter Email :" /> <br /> 
                <input class="form-control" type="text" name="t3" value="<%=br["pphone"] %>" placeholder="Enter Phone :" /> <br /> 
                <input class="form-control" type="date" name="t4" value="<%=br["pdate"] %>" placeholder="Enter Date:" /> <br /> 
                <input class="form-control" type="time" name="t5" value="<%=br["ptime"] %>" placeholder="Enter Time:"/> <br /> 
                <input class="form-control" type="text" name="t6" value="<%=br["pdis"] %>" placeholder="Enter Dis :" /> 
                <button class="btn btn-success" style="margin:10px;">Update</button>     
                </form>
      </div></center> 
</body>
</html>
