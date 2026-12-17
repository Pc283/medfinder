<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<jsp:useBean id="med" class="vgt.models.MedicalModels"/>
<jsp:setProperty name="med" property="*"/>

<style>
    body{
        background:linear-gradient(135deg,#f8fffe,#eefaf7);
    }

    .success-card{
        max-width:600px;
        margin:60px auto;
        background:white;
        padding:40px;
        border-radius:20px;
        text-align:center;
        box-shadow:0 10px 30px rgba(0,0,0,0.12);
        animation:floatCard 4s ease-in-out infinite;
    }

    @keyframes floatCard{
        0%{
            transform:translateY(0px);
        }
        50%{
            transform:translateY(-5px);
        }
        100%{
            transform:translateY(0px);
        }
    }

    .page-title{
        color:#198754;
        font-weight:bold;
        margin-bottom:25px;
    }

    .success-message{
        font-size:24px;
        font-weight:600;
        color:#198754;
        margin:25px 0;
    }

    .continue-btn{
        display:inline-block;
        background:#198754;
        color:white;
        text-decoration:none;
        padding:14px 40px;
        border-radius:12px;
        font-size:18px;
        font-weight:bold;
        transition:0.3s;
    }

    .continue-btn:hover{
        color:white;
        transform:translateY(-2px);
        box-shadow:0 5px 15px rgba(25,135,84,0.3);
    }

    .line{
        width:80px;
        height:4px;
        background:#198754;
        margin:15px auto 25px;
        border-radius:20px;
    }
</style>
<div class="success-card">
    <h1 class="page-title">Profile Updated</h1>
    <div class="line"></div>
    <%   
        
        

        int a = med.updateMedical();
        String msg = "Not saved";
        if (a == 1) {
            msg = "Saved";
        }
    %>

    <div class="success-message">
        <%= msg%>
    </div>

    <a href="MedicalHome.jsp" class="continue-btn">
        Continue
    </a>
</div>
    <%@include file="c2.jsp"%>       