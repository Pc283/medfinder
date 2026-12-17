<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="b1.jsp"%>
<jsp:useBean id="adm" class="vgt.models.AdminModels"/>
<jsp:setProperty name="adm" property="*"/>

<div class="container mt-5">

<div class="row justify-content-center">
<div class="col-md-6">

<div class="card shadow border-0 rounded-5">

<%
String opass,newpass,cpass;
opass=request.getParameter("password");
newpass=request.getParameter("newpassword");

if (opass == null || newpass == null ) {
    response.sendRedirect("../Login.jsp");
} else {

     
    int a = adm.updateAdminPass();

    if (a == 1) {
%>

<div class="card-body text-center p-5">

    <div class="alert alert-success mb-4">
        <h5 class="mb-0">Password Updated Successfully </h5>
    </div>

    <a href="ChangePassword.jsp" class="btn btn-primary">
        Go Back
    </a>

</div>

<%
    } else {
%>

<div class="card-body text-center p-5">

    <div class="alert alert-danger mb-4">
        <h5 class="mb-0">Error: Old Password is Wrong </h5>
    </div>

    <a href="ChangePassword.jsp" class="btn btn-warning">
        Try Again
    </a>

</div>

<%
    }
}
%>

</div>

</div>
</div>

</div>

<%@include file="b2.jsp"%>