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
        margin-bottom:20px;
    }

    .line{
        width:80px;
        height:4px;
        background:#198754;
        margin:15px auto 25px;
        border-radius:20px;
    }

    .success-msg{
        font-size:24px;
        font-weight:bold;
        color:#198754;
        margin:25px 0;
    }

    .continue-btn{
        display:inline-block;
        text-decoration:none;
        background:#198754;
        color:white;
        padding:14px 35px;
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
</style>
<div class="result-card">
    <h1 class="page-title">Medicine Registration</h1>
    <div class="line"></div>


    <%
        //send data to table 1
        int a = medi.SaveMedicine();
        String msg = "Data not saved";

        if (a == 1) {
            msg = "Data Saved";
        }

    %>


    <div class="success-msg">
        <%=msg%>
    </div>

    <a href="ShowMedicine.jsp" class="continue-btn">
        Continue
    </a>

</div>
<%@include file="c2.jsp"%>            
