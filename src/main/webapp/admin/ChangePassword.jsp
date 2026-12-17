<%@include file="b1.jsp"%>

<div class="container mt-5">

<div class="row justify-content-center">
<div class="col-md-5">

<div class="card shadow border-0 rounded-5">

    <div class="card-header bg-primary text-white text-center py-3 rounded-top-5">
        <h4 class="mb-0">Change Password</h4>
    </div>

    <div class="card-body p-4">

        <form method="post" action="ChangePassword1.jsp" onsubmit="return validateForm()">
            
            <input type="hidden" name="email" value="<%=e1%>">

            <!-- OLD PASSWORD -->
            <div class="mb-4">
                <label class="form-label fw-semibold">Old Password</label>
                <input type="password" name="password" id="opass" class="form-control py-2">
                <span id="sp1"></span>
            </div>

            <!-- NEW PASSWORD -->
            <div class="mb-4">
                <label class="form-label fw-semibold">New Password</label>
                <input type="password" name="newpassword" id="pass" class="form-control py-2">
                <span id="sp2"></span>
            </div>

            <!-- CONFIRM PASSWORD -->
            <div class="mb-4">
                <label class="form-label fw-semibold">Confirm Password</label>
                <input type="password" name="confirm" id="cpass" class="form-control py-2">
                <span id="sp3"></span>
            </div>

            <!-- BUTTON -->
            <button type="submit" class="btn btn-success w-100 py-2">
                Change Password
            </button>

        </form>

    </div>
</div>

</div>
</div>

</div>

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

<%@include file="b2.jsp"%>