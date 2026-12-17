<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="b1.jsp"%>
<jsp:useBean id="adm" class="vgt.models.AdminModels"/>
<jsp:setProperty name="adm" property="*"/>
<style>
    .success-card{
        max-width:600px;
        margin:50px auto;
        padding:35px;
        background:white;
        border-radius:20px;
        box-shadow:0 8px 25px rgba(0,0,0,0.15);
        text-align:center;
    }

    .success-title{
        color:#198754;
        margin-bottom:20px;
        font-weight:bold;
    }

    .success-msg{
        font-size:18px;
        margin:12px 0;
    }

    .action-btn{
        margin-top:20px;
        border-radius:10px;
    }
</style>

<div class="success-card">

    <h2 class="success-title">
        Admin Registration Complete
    </h2>

    <%        int result = adm.SaveAdmin();

        String msg = "Data not saved";

        if (result == 1) {
            msg = "Data Saved Successfully";
        }

    %>

    <div class="success-msg">
        <%=msg%>
    </div>

   
    <a href="AdminReg.jsp" class="btn btn-success action-btn">
        Register Another Admin
    </a>

</div>
<%@include file="b2.jsp"%>


