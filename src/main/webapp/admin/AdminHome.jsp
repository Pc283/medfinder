<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="b1.jsp"%>
<%@page import="java.util.ArrayList" %>
<%@page import="vgt.models.AdminModels" %>


<h1 class="text-center mt-4">
    Admin Dashboard
</h1>

<p class="text-center text-muted">
    Manage your medical store system efficiently
</p>
<%      
        int count=0;
        ArrayList<AdminModels> data=AdminModels.getAdmin(e1);
        for(int i=0;i<data.size();i++)
        {
            count++;
            AdminModels ad=data.get(i);
            String name,address,contact,email;

            name=ad.getName();
            address=ad.getAddress();
            contact=ad.getContact();
            email=ad.getEmail();
            
%>
<div class="alert alert-info text-center mt-4">
    <i class="bi bi-person-heart"></i>
    Welcome back, <strong><%=name%></strong>
</div>

<div class="Admin-Card">

    <div class="profile-icon text-center">
        <i class="bi bi-person-circle"></i>
    </div>

    <h3 class="text-center mb-4">
        <%= name%>
    </h3>

    <div class="info">
        <strong>Name:</strong><%= name%>
    </div>

    <div class="info">
        <strong>Contact:</strong><%= contact%>
    </div>

    <div class="info">
        <strong>Address:</strong><%= address%>
    </div>

    <div class="info">
        <strong>Email:</strong><%= email%>
    </div>

    <%
        }

    %>


    

    <div class="d-flex gap-2 mt-3">

        <form method="post" action="AdminProfile.jsp" class="flex-fill">
            <input type="hidden" name="email" value="<%=e1%>"/>
            <button type="submit" class="btn btn-primary w-100">
                <i class="bi bi-pencil-square"></i> Edit Profile
            </button>
        </form>

        <form method="post" action="ChangePassword.jsp" class="flex-fill">
            <input type="hidden" name="email" value="<%=e1%>"/>
            <button type="submit" class="btn btn-warning w-100">
                <i class="bi bi-key"></i> Change Password
            </button>
        </form>

    </div>


</div>

<%@include file="b2.jsp"%>
