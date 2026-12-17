<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="../admin/b1.jsp"%>
<jsp:useBean id="med" class="vgt.models.MedicalModels"/>
<jsp:setProperty name="med" property="*"/>
<div class="container mt-5">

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

        .success-icon{
            font-size:60px;
            margin-bottom:15px;
        }

        .success-title{
            color:#198754;
            font-weight:bold;
            margin-bottom:20px;
        }

        .msg{
            font-size:18px;
            margin:10px 0;
        }

        .home-btn{
            margin-top:20px;
        }
    </style>

    <%           
        

        //send data to table 1
        int a = med.SaveMedical();
        String msg = "Data not saved";

        if (a == 1) {
            msg = "Data Saved";
        }

        

    %>

    <div class="success-card">

        <div class="success-icon">
            <i class="bi bi-check-circle-fill text-success"></i>
        </div>

        <h2 class="success-title">
            Medical Store Registration
        </h2>

        <div class="msg">
            <%=msg%>
        </div>

        
        <a href="MedicalReg.jsp" class="btn btn-success home-btn">
            Register Another Store
        </a>

    </div>

    <%@include file="../admin/b2.jsp"%>



