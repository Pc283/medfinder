<%@include file="../admin/b1.jsp"%>

<head>
    <style>

        .head{
            text-align:center;
            color:#0d6efd;
            margin-bottom:25px;
            font-weight:bold;
        }

        body{
            background:#f8f9fa;
        }

        .f1{
            width:650px;
            padding:35px;
            margin:40px auto;
            background:white;
            border-radius:20px;
            box-shadow:0 8px 25px rgba(0,0,0,0.15);
            transition:0.3s;
        }

        .f1:hover{
            transform:translateY(-5px);
        }

        label{
            font-weight:600;
            color:#495057;
            margin-bottom:5px;
            display:block;
        }

        p{
            margin-bottom:18px;
        }

        input{
            width:100%;
            padding:10px 12px;
            border:1px solid #ced4da;
            border-radius:10px;
            outline:none;
            transition:0.3s;
        }

        input:focus{
            border-color:#78c2ad;
            box-shadow:0 0 8px rgba(120,194,173,0.4);
        }

        .btn{
            width:100%;
            background:#78c2ad;
            color:white;
            border:none;
            border-radius:10px;
            font-size:18px;
            padding:10px;
            transition:0.3s;
        }

        .btn:hover{
            background:#5ea392;
            color:white;
        }

        form{
            max-width:700px;
        }

    </style>

    <script>

        function check_alpha(str)
        {
            let pat = /^[A-Za-z ]+$/;
            return pat.test(str);
        }

        function validateForm()
        {
            let Storename = document.getElementById("txt1").value.trim();
            let Ownername = document.getElementById("txt2").value.trim();
            let LicenseNo = document.getElementById("txt3").value.trim();
            let address = document.getElementById("txt4").value.trim();
            let contact = document.getElementById("txt5").value.trim();
            let email = document.getElementById("txt6").value.trim();
            let password = document.getElementById("txt7").value;
            let confirmPassword = document.getElementById("txt8").value;

            let contactPattern = /^[6-9][0-9]{9}$/;
            let emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (Storename === "")
            {
                alert("Enter Store Name");
                document.getElementById("txt1").focus();
                return false;
            }

            if (Ownername === "")
            {
                alert("Enter Owner Name");
                document.getElementById("txt2").focus();
                return false;
            }

            if (!check_alpha(Ownername))
            {
                alert("Owner Name should contain only alphabets");
                document.getElementById("txt2").focus();
                return false;
            }

            if (LicenseNo === "")
            {
                alert("Enter License Number");
                document.getElementById("txt3").focus();
                return false;
            }

            if (address === "")
            {
                alert("Enter Address");
                document.getElementById("txt4").focus();
                return false;
            }

            if (!contactPattern.test(contact))
            {
                alert("Enter valid 10 digit contact number starting with 6-9");
                document.getElementById("txt5").focus();
                return false;
            }

            if (!emailPattern.test(email))
            {
                alert("Enter valid email address");
                document.getElementById("txt6").focus();
                return false;
            }

            if (password.length < 6)
            {
                alert("Password must be at least 6 characters");
                document.getElementById("txt7").focus();
                return false;
            }

            if (password !== confirmPassword)
            {
                alert("Password and Confirm Password do not match");
                document.getElementById("txt8").focus();
                return false;
            }

            return true;
        }

    </script>
</head>


<form class="f1" method="post" action="MedicalReg1.jsp" onsubmit="return validateForm()">

    <h1 class="head">Register Medical Store</h1>
    <p style="text-align:center;color:gray;margin-top:-15px;margin-bottom:25px;">
        Enter medical store details below
    </p>

    <p>
        <label for="txt1">Store Name</label>
        <input type="text" name="storename" id="txt1">
    </p>

    <p>
        <label for="txt2">Owner Name</label>
        <input type="text" name="ownername" id="txt2">
    </p>

    <p>
        <label for="txt3">License Number</label>
        <input type="text" name="licenseno" id="txt3">
    </p>

    <p>
        <label for="txt4">Address</label>
        <input type="text" name="address" id="txt4">
    </p>

    <p>
        <label for="txt5">Contact Number</label>
        <input type="text" name="contact" id="txt5">
    </p>

    <p>
        <label for="txt6">Email</label>
        <input type="text" name="email" id="txt6">
    </p>

    <p>
        <label for="txt7">Password</label>
        <input type="password" name="password" id="txt7">
    </p>

    <p>
        <label for="txt8">Confirm Password</label>
        <input type="password" name="confirm" id="txt8">
    </p>

    <p style="text-align:center;">
        <button class="btn" type="submit" name="B1">Register Medical Store </button>
    </p>

</form>



<%@include file="../admin/b2.jsp"%>