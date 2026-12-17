<%@include file="c1.jsp"%>
 <style>
body{
    background:linear-gradient(135deg,#f8fffe,#eefaf7);
}

.password-card{
    max-width:550px;
    margin:50px auto;
    background:white;
    padding:40px;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,0.12);
    animation:floatCard 4s ease-in-out infinite;
}

@keyframes floatCard{
    0%{transform:translateY(0px);}
    50%{transform:translateY(-5px);}
    100%{transform:translateY(0px);}
}

.page-title{
    text-align:center;
    color:#198754;
    font-weight:bold;
    margin-bottom:30px;
}

.form-label{
    display:block;
    font-weight:600;
    margin-bottom:8px;
    color:#444;
}

.form-control{
    width:100%;
    padding:12px;
    border:1px solid #ced4da;
    border-radius:10px;
    margin-bottom:20px;
}

.form-control:focus{
    outline:none;
    border-color:#198754;
    box-shadow:0 0 8px rgba(25,135,84,0.2);
}

.btn-area{
    text-align:center;
    margin-top:25px;
}

.change-btn{
    background:#198754;
    color:white;
    border:none;
    padding:14px 40px;
    border-radius:12px;
    font-size:18px;
    font-weight:bold;
    min-width:220px;
    transition:0.3s;
}

.change-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 5px 15px rgba(25,135,84,0.3);
}

span{
    color:red;
    font-size:14px;
}
</style>

<div class="password-card">
<h1 class="page-title">Change Password</h1>

<form method="post" action="ChangePasswordMed1.jsp" onsubmit="return validateForm()">

    <input type="hidden" name="email" value="<%=e1%>"><div>
        
    <label class="form-label">Old Password</label>
    <input type="password" class="form-control" name="password" id="opass">
    <span id="sp1"></span>
</div>

    <div>
    <label class="form-label">New Password</label>
    <input type="password" class="form-control" name="newpassword" id="pass">
    <span id="sp2"></span>
</div>
    
    <div>
    <label class="form-label">Confirm Password</label>
    <input type="password" class="form-control" name="confirm" id="cpass">
    <span id="sp3"></span>
</div>

    <div class="btn-area">
    <button type="submit" class="change-btn">Change Password</button>
</div>
    
</form>

<script>
    function validateForm()
    {
        let password=document.getElementById("pass").value;
        let confirm=document.getElementById("cpass").value;
        let opassword=document.getElementById("opass").value;
        
        if (password !== confirm)
        {
            alert("Passwords Do Not Match");
            document.getElementById("cpass").focus();
            return false;
        }
        
        if (opassword === "" || opassword === null)
        {
            alert("Enter Old Paassword");
            document.getElementById("opass").focus();
            return false;
        } 

        if (password === "" || password === null)
        {
            alert("Enter New Password ");
            document.getElementById("pass").focus();
            return false;
        } 
        
        if (confirm === "" || confirm === null)
        {
            alert("Enter Confirm Password");
            document.getElementById("pass").focus();
            return false;
        } 

        return true;
    }
    </script>
    
</div>
<%@include file="c2.jsp"%>    

