<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<jsp:useBean id="medi" class="vgt.models.MedicineModels"/>
<jsp:setProperty name="medi" property="*"/>
<style>
    body{
        background:linear-gradient(135deg,#f8fffe,#eefaf7);
    }

    .result-card{
        max-width:650px;
        margin:60px auto;
        background:white;
        padding:40px;
        border-radius:25px;
        text-align:center;
        box-shadow:0 12px 35px rgba(0,0,0,0.12);
        animation:floatCard 4s ease-in-out infinite;
    }

    @keyframes floatCard{
        0%{
            transform:translateY(0);
        }
        50%{
            transform:translateY(-8px);
        }
        100%{
            transform:translateY(0);
        }
    }

    .result-title{
        color:#dc3545;
        font-weight:700;
        margin-bottom:25px;
    }

    .status-msg{
        font-size:24px;
        font-weight:600;
        color:#198754;
        margin:25px 0;
    }

    .continue-btn{
        display:inline-block;
        margin-top:15px;
        padding:12px 35px;
        background:#0d6efd;
        color:white;
        text-decoration:none;
        border-radius:12px;
        font-size:18px;
        font-weight:600;
        transition:.3s;
    }

    .continue-btn:hover{
        background:#0b5ed7;
        color:white;
        transform:translateY(-2px);
    }

    .delete-icon{
        font-size:60px;
        color:#dc3545;
        margin-bottom:15px;
    }
</style>

<div class="result-card">

    <h1 class="result-title">
        Delete Medicine Data
    </h1>

    <div class="delete-icon">
        ×
    </div>
    <%          
        
        int a = medi.deleteMedicine();
        String msg = "Data not deleted";
        if (a == 1) {
            msg = "Data deleted";
        }
    %>

    <h3 class="status-msg">
        <%= msg%>
    </h3>

    <a href="ShowMedicine.jsp" class="continue-btn">
        Continue
    </a>

</div>

<%@include file="c2.jsp"%>        