<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="../admin/b1.jsp"%>
<%@page import="java.util.ArrayList" %>
<%@page import="vgt.models.MedicalModels" %>
<style>
    .head
    {
        text-align: center;
        color: #0d6efd;
        margin-bottom: 20px;
        font-weight: bold;
    }
    
    body
    {
        background-color: #f8f9fa;
    }

    .f1
    {
        width: 500px;
        padding: 25px;
        margin: 20px auto;
        background-color: white;
        border-radius: 20px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.15);
        transition: 0.3s;
    }

    .f1:hover
    {
        transform: translateY(-5px);
    }

    .a1,.a2,.a3,.a4,.a5,.a6,.a7
    {
        font-weight: bold;
        color: #495057;
    }

    .btn
    {
        width: 100%;
        border-radius: 10px;
        margin-top: 5px;
    }
    
</style>
<div class="container mt-4">
    <h1 class="text-center mb-4">
        Manage Medical Stores
    </h1>
</div>

<%              
                int count = 0;
                ArrayList<MedicalModels> data = MedicalModels.getMedicals();
                for (int i = 0; i < data.size(); i++) {
                    count++;
                    MedicalModels ad = data.get(i);
                    String storename,ownername,licenseno, address, contact, email;

                    storename=ad.getStorename();
                    ownername=ad.getOwnername();
                    licenseno=ad.getLicenseno();
                    address = ad.getAddress();
                    contact = ad.getContact();
                    email = ad.getEmail();

            %>
<div class="f1">

    <h3 class="head"> Medical Store Details </h3>
    
    <hr>

    <p><span class="a1">Store Name:</span> <%=storename%></p>

    <p><span class="a2">Owner Name:</span> <%=ownername%></p>

    <p><span class="a3">License Number:</span> <%=licenseno%></p>

    <p><span class="a4">Address:</span> <%=address%></p>

    <p><span class="a5">Contact Number:</span> <%=contact%></p>



    <form method="post" action="EditMedical.jsp">
        <input type="hidden" name="H1" value="<%=email%>"/>
        <button type="submit" class="btn btn-primary">Edit Store</button>
    </form>

    

    <form method="post" action="DeleteMedical.jsp">
        <input type="hidden" name="H1" value="<%=email%>"/>
        <button type="submit" class="btn btn-danger">Delete Store</button>
    </form>

</div>          
<%
    }
%>

<%@include file="../admin/b2.jsp"%>
