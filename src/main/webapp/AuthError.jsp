<%@include file="a1.jsp"%>
<style>
.auth-card{
    max-width:600px;
    margin:80px auto;
    background:white;
    padding:40px;
    text-align:center;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,0.12);
    animation: floatCard 4s ease-in-out infinite;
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

.error-title{
    color:#dc3545;
    font-weight:bold;
    margin-bottom:20px;
}

.error-message{
    color:#555;
    margin-bottom:25px;
}

.login-btn{
    background:#0d6efd;
    color:white;
    text-decoration:none;
    padding:12px 30px;
    border-radius:12px;
    font-weight:bold;
    transition:0.3s;
    display:inline-block;
}

.login-btn:hover{
    transform:translateY(-2px);
    color:white;
    box-shadow:0 5px 15px rgba(13,110,253,0.3);
}
</style>
<div class="auth-card">

    <h1 class="error-title">
        Authorization Error
    </h1>

    <h3 class="error-message">
        You are not authorized to access this page.
    </h3>

    <a href="Login.jsp" class="login-btn">
        Go To Login
    </a>

</div>
<%@include file="a2.jsp"%>