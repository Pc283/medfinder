<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="../admin/b1.jsp"%>
<jsp:useBean id="med" class="vgt.models.MedicalModels"/>
<jsp:setProperty name="med" property="*"/>
<style>
    .result-card{
        max-width:600px;
        margin:50px auto;
        padding:35px;
        background:white;
        border-radius:20px;
        box-shadow:0 8px 25px rgba(0,0,0,0.15);
        text-align:center;
    }

    .result-title{
        color:#0d6efd;
        margin-bottom:20px;
        font-weight:bold;
    }

    .result-msg{
        font-size:18px;
        margin:12px 0;
    }

    .continue-btn{
        margin-top:20px;
        border-radius:10px;
    }
</style>

<div class="result-card">

    <h2 class="result-title">
        Medical Store Updated
    </h2>
    <%       
        //send data to table
        int a = med.updateMedical();
        String msg = "Data not saved";

        if (a == 1) {
            msg = "Data Saved";
        }

        
    %>

    <div class="result-msg">
        <%=msg%>
    </div>

   
    <a href="ShowMedical.jsp" class="btn btn-success continue-btn">
        Continue
    </a>

</div>


<%@include file="../admin/b2.jsp"%>                        

