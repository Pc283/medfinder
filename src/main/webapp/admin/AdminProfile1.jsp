<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="b1.jsp"%>
<jsp:useBean id="adm" class="vgt.models.AdminModels"/>
<jsp:setProperty name="adm" property="*"/>

<h1>Profile</h1>
<%
    
       int aa=adm.updateAdmin();
       String msg="Not saved";
       if(aa==1)
       {
           msg="Saved";
       }
       %>
       
       <h3>
           <%= msg %>
       </h3>
       
       <h2>
           <a href="AdminHome.jsp">Continue</a>
       </h2>
<%@include file="b2.jsp"%>