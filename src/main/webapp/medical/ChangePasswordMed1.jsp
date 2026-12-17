<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<jsp:useBean id="med" class="vgt.models.MedicalModels"/>
<jsp:setProperty name="med" property="*"/>

<style>
    body{
        background:linear-gradient(135deg,#f8fffe,#eefaf7);
    }

    .result-card{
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
        margin-bottom:20px;
    }

    .success-msg{
        font-size:24px;
        font-weight:bold;
        color:#198754;
        margin:25px 0;
    }

    .error-msg{
        font-size:24px;
        font-weight:bold;
        color:#dc3545;
        margin:25px 0;
    }

    .action-btn{
        display:inline-block;
        background:#198754;
        color:white;
        text-decoration:none;
        padding:14px 35px;
        border-radius:12px;
        font-size:18px;
        font-weight:bold;
        transition:0.3s;
    }

    .action-btn:hover{
        color:white;
        transform:translateY(-2px);
        box-shadow:0 5px 15px rgba(25,135,84,0.3);
    }

    .retry-btn{
        background:#dc3545;
    }

    .retry-btn:hover{
        box-shadow:0 5px 15px rgba(220,53,69,0.3);
    }
</style>

<div class="result-card">
    <h1 class="page-title">Password Update</h1>

    <%       
        String opass, newpass;
        opass = request.getParameter("password");
        newpass = request.getParameter("newpassword");

        if (opass == null || newpass == null) {
            response.sendRedirect("../Login.jsp");
        } 
        else 
        {
            int a = med.updateMedicalPass();

            if (a == 1) {
    %>
    <div class="success-msg">
        Password Updated Successfully
    </div>

    <a href="MedicalHome.jsp" class="action-btn">
        Continue
    </a>

    <%
    } else {
    %>
    <div class="error-msg">
        Old Password is Incorrect
    </div>

    <a href="ChangePasswordMed.jsp" class="action-btn retry-btn">
        Try Again
    </a>
    <%
            }
        }

    %>
</div>
<%@include file="c2.jsp"%>