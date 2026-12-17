<%@include file="b1.jsp"%>

<script>
    function check_alpha(str) {
            let f, pat;
            pat = /^[a-z A-Z]*$/;
            f = pat.test(str);
            return f;
        }
    function validateForm()
    {
        let name = document.getElementById("txt1").value.trim();
        let address = document.getElementById("txt2").value.trim();
        let contact = document.getElementById("txt3").value.trim();
        let email = document.getElementById("txt4").value.trim();
        let password = document.getElementById("txt5").value;
        let confirmPassword = document.getElementById("txt6").value;

        let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        let contactPattern = /^[6-9][0-9]{9}$/;

        if (name === "" || name === null)
        {
            alert("Enter Name");
            document.getElementById("txt1").focus();
            return false;
        }

        if (check_alpha(name) === false) {

            alert("Enter only Alaphabets");
            document.getElementById("txt1").select();
            return false;

        }

        if (address === "")
        {
            alert("Enter Address");
            document.getElementById("txt2").focus();
            return false;
        }

        if (!contactPattern.test(contact))
        {
            alert("Enter Valid 10 Digit Contact Number");
            document.getElementById("txt3").focus();
            return false;
        }

        if (!emailPattern.test(email))
        {
            alert("Enter Valid Email Address");
            document.getElementById("txt4").focus();
            return false;
        }

        if (password.length < 6)
        {
            alert("Password Must Be At Least 6 Characters");
            document.getElementById("txt5").focus();
            return false;
        }

        if (password !== confirmPassword)
        {
            alert("Passwords Do Not Match");
            document.getElementById("txt6").focus();
            return false;
        }

        return true;

      
    }
</script>
<div class="text-center mt-4">
    <h1>Add New Admin</h1>
    <p class="text-muted">Create a new administrator account</p>
</div>

<div class="card shadow p-4 mx-auto mt-4" style="max-width:700px;">
    <form method="post" action="AdminReg1.jsp" onsubmit="return validateForm()">
        <div class="mb-3">
            <label for="txt1" class="form-label">Full Name</label>
            <input type="text"
                   class="form-control"
                   name="name"
                   id="txt1"
                   placeholder="Enter full name"/>
        </div>

        <div class="mb-3">
            <label for="txt2" class="form-label">Address</label>
            <input type="text"
                   class="form-control"
                   name="address"
                   id="txt2"
                   placeholder="Enter address"/>
        </div>

        <div class="mb-3">
            <label for="txt3" class="form-label">Contact Number</label>
            <input type="text"
                   class="form-control"
                   name="contact"
                   id="txt3"
                   placeholder="Enter contact number"/>
        </div>

        <div class="mb-3">
            <label for="txt4" class="form-label">Email Address</label>
            <input type="email"
                   class="form-control"
                   name="email"
                   id="txt4"
                   placeholder="Enter email address"/>
        </div>

        <div class="mb-3">
            <label for="txt5" class="form-label">Password</label>
            <input type="password"
                   class="form-control"
                   name="password"
                   id="txt5"
                   placeholder="Enter password"/>
        </div>

        <div class="mb-3">
            <label for="txt6" class="form-label">Confirm Password</label>
            <input type="password"
                   class="form-control"
                   name="confirm"
                   id="txt6"
                   placeholder="Confirm password"/>
        </div>

        <button type="submit"
                name="B1"
                class="btn btn-success w-100">
            Register Admin
        </button>
    </form>
</div>
<%@include file="b2.jsp"%>

