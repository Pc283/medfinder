<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<jsp:useBean id="medi" class="vgt.models.MedicineModels"/>
<jsp:setProperty name="medi" property="*"/>
<%    
    e1 = session.getAttribute("email").toString();
    medi.setEmail(e1);
%>
<style>
    body{
        background:linear-gradient(135deg,#f8fffe,#eefaf7);
    }

    .result-card{
        max-width:650px;
        margin:70px auto;
        background:white;
        padding:45px;
        text-align:center;
        border-radius:20px;
        box-shadow:0 10px 30px rgba(0,0,0,0.12);
        animation:floatCard 4s ease-in-out infinite;
    }

    @keyframes floatCard{
        0%{
            transform:translateY(0);
        }
        50%{
            transform:translateY(-5px);
        }
        100%{
            transform:translateY(0);
        }
    }

    .page-title{
        color:#198754;
        font-weight:bold;
        margin-bottom:10px;
    }

    .line{
        width:80px;
        height:4px;
        background:#198754;
        margin:15px auto 30px;
        border-radius:20px;
    }

    .success-msg{
        font-size:26px;
        font-weight:bold;
        color:#198754;
        margin:25px 0;
    }

    .btn-area{
        margin-top:30px;
    }

    .action-btn{
        display:inline-block;
        text-decoration:none;
        background:#198754;
        color:white;
        padding:12px 30px;
        margin:8px;
        border-radius:12px;
        font-size:17px;
        font-weight:bold;
        transition:0.3s;
    }

    .action-btn:hover{
        color:white;
        transform:translateY(-2px);
        box-shadow:0 5px 15px rgba(25,135,84,0.3);
    }

    .home-btn{
        background:#0d6efd;
    }

    .home-btn:hover{
        box-shadow:0 5px 15px rgba(13,110,253,0.3);
    }
</style>

<div class="result-card">
    <h1 class="page-title">Medicine Updated</h1>
    <div class="line"></div>

    <%     

        int a = medi.updateMedicine();
        String msg = "Not saved";

        if (a == 1) {
            msg = "Saved Successfully";
        }
    %>

    <div class="success-msg">
        <%= msg%>
    </div>

    <div class="btn-area">

        <a href="ShowMedicine.jsp" class="action-btn">
            Continue
        </a>

        <a href="MedicalHome.jsp" class="action-btn home-btn">
            Home
        </a>

    </div>

</div>
<%@include file="c2.jsp"%>       
