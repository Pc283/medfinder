<%@include file="a1.jsp"%>
<style>
.fail-card{
    max-width:550px;
    margin:80px auto;
    background:white;
    padding:40px;
    text-align:center;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,0.12);
    animation: floatCard 4s ease-in-out infinite;
}

@keyframes floatCard{
    0%{transform:translateY(0px);}
    50%{transform:translateY(-5px);}
    100%{transform:translateY(0px);}
}

.fail-title{
    color:#dc3545;
    font-weight:bold;
    margin-bottom:20px;
}

.fail-msg{
    color:#666;
    margin-bottom:30px;
}

.retry-btn{
    background:#dc3545;
    color:white;
    text-decoration:none;
    padding:12px 28px;
    border-radius:12px;
    font-weight:bold;
    transition:0.3s;
    display:inline-block;
}

.retry-btn:hover{
    color:white;
    transform:translateY(-2px);
    box-shadow:0 5px 15px rgba(220,53,69,0.3);
}
</style>
<div class="fail-card">

    <h1 class="fail-title">
        Login Failed
    </h1>

    <h3 class="fail-msg">
        Invalid Email or Password
    </h3>

    <a href="Login.jsp" class="retry-btn">
        Try Again
    </a>

</div>

<%@include file="a2.jsp"%>

