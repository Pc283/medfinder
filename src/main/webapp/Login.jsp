<%@include file="a1.jsp"%>
<style>
    body{
        background: linear-gradient(135deg, #f5fffd, #eefcf9);
    }

    @keyframes floatCard
    {
        0%
        {
            transform: translateY(0px);
            box-shadow:0 10px 30px rgba(0,0,0,0.15);
        }

        50%
        {
            transform: translateY(-10px);
            box-shadow:0 20px 40px rgba(0,0,0,0.25);
        }

        100%
        {
            transform: translateY(0px);
            box-shadow:0 10px 30px rgba(0,0,0,0.15);
        }
    }
    
    .login-card{
        max-width:450px;
        margin:70px auto;
        padding:35px;
        background:rgba(255,255,255,0.95);
        border-radius:25px;
        box-shadow:0 10px 30px rgba(0,0,0,0.15);
        backdrop-filter: blur(10px);
    }

    .login-title{
        text-align:center;
        color:#0d6efd;
        margin-bottom:10px;
        font-weight:bold;
    }

    .login-subtitle{
        text-align:center;
        color:gray;
        margin-bottom:25px;
    }

    .form-group{
        margin-bottom:18px;
    }

    .form-group label{
        display:block;
        font-weight:600;
        margin-bottom:6px;
    }

    .form-group input{
        width:100%;
        padding:10px 12px;
        border:1px solid #ced4da;
        border-radius:12px;
        transition:0.3s;
    }

    .form-group input:focus{
        outline:none;
        border-color:#78c2ad;
        box-shadow:0 0 8px rgba(120,194,173,0.4);
    }

    .login-btn{
        width:100%;
        border-radius:12px;
        padding:10px;
        font-size:18px;
    }

    .login-icon{
        text-align:center;
        font-size:60px;
        margin-bottom:15px;
    }
</style>

<div class="login-card">

    <div class="login-icon">
        <i class="bi bi-shield-lock"></i>
    </div>

    <h2 class="login-title">
        Welcome Back
    </h2>

    <p class="login-subtitle">
        Sign in to continue
    </p>

    <form method="post" action="CheckLogin.jsp" onsubmit="return validateForm()">

        <div class="form-group">
            <label>Email Address</label>
            <input type="email" name="email" id="txt1"/>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" id="txt2"/>
        </div>

        <div class="form-group">
            <button type="submit" class="btn btn-primary login-btn">
                Login
            </button>

        </div>


    </form>
</div>

<script>
    function validateForm()
    {
        let email = document.getElementById("txt1").value;
        let password = document.getElementById("txt2").value;
        let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (email === "")
        {
            alert("Enter E-mail");
            document.getElementById("txt1").focus();
            return false;
        } else if (!emailPattern.test(email))
        {
            alert("Enter Valid Email Address");
            document.getElementById("txt1").focus();
            return false;
        } else if (password === "")
        {
            alert("Enter Password");
            document.getElementById("txt2").focus();
            return false;
        } else if (password.length < 6)
        {
            alert("Password Must Be At Least 6 Characters");
            document.getElementById("txt2").focus();
            return false;
        }

        return true;
    }
</script>
<%@include file="a2.jsp"%>    

