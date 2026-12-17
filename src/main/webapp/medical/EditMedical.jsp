<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="../admin/b1.jsp"%>

<style>
    .edit-card{
        max-width:700px;
        margin:40px auto;
        padding:35px;
        background:white;
        border-radius:20px;
        box-shadow:0 8px 25px rgba(0,0,0,0.15);
    }

    .edit-title{
        text-align:center;
        color:#0d6efd;
        margin-bottom:25px;
        font-weight:bold;
    }

    .form-group{
        margin-bottom:18px;
    }

    .form-group label{
        display:block;
        font-weight:600;
        margin-bottom:5px;
        color:#495057;
    }

    .form-group input{
        width:100%;
        padding:10px 12px;
        border:1px solid #ced4da;
        border-radius:10px;
        transition:0.3s;
    }

    .form-group input:focus{
        border-color:#78c2ad;
        box-shadow:0 0 8px rgba(120,194,173,0.4);
        outline:none;
    }

    .save-btn{
        width:100%;
        border-radius:10px;
        padding:10px;
        font-size:18px;
    }

    .back-link{
        text-align:center;
        margin-top:20px;
    }
</style>

<%    
    String email = request.getParameter("H1");
    
    MyLib obj=new MyLib();
    Connection cn=obj.db_connect();

    String s1 = "select * from medicaldata where email=?";
    String s2 = "select * from logindata where email=?";

    PreparedStatement p1 = cn.prepareStatement(s1);
    PreparedStatement p2 = cn.prepareStatement(s2);
    p1.setString(1, email);
    p2.setString(1, email);
    ResultSet r1 = p1.executeQuery();
    ResultSet r2 = p2.executeQuery();

    if (r1.next() && r2.next()) {
        String storename, ownername, lno, address, contact, emailaddress, password;
        storename = r1.getString("store_name");
        ownername = r1.getString("owner_name");
        lno = r1.getString("license_no");
        address = r1.getString("address");
        contact = r1.getString("contact");
        emailaddress = r1.getString("email");
        password = r2.getString("password");
%>

<div class="edit-card">

    <h2 class="edit-title">Edit Medical Store </h2>

    <form method="post" action="EditMedical1.jsp" onsubmit="return validateForm()">

        <div class="form-group">
            <label>Store Name</label>
            <input type="text" name="storename" id="txt1" value="<%= storename%>" />
        </div>
        <div class="form-group">
            <label>Owner Name</label>
            <input type="text" name="ownername" id="txt2" value="<%= ownername%>" />
        </div>
        <div class="form-group">
            <label>License Number</label>
            <input type="text" id="txt3" name="licenseno" value="<%= lno%>" />
        </div>
        <div class="form-group">
            <label>Address</label>
            <input type="text" id="txt4" name="address" value="<%= address%>" />
        </div>
        <div class="form-group">
            <label>Contact Number</label>
            <input type="text" id="txt5" name="contatc" value="<%= contact%>" />
        </div>
        <div class="form-group">
            <label>Email Address</label>
            <input readonly type="text" name="email" value="<%= emailaddress%>" />
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" value="<%= password%>" />
        </div>
        <button type="submit" class="btn btn-success save-btn">
            Save Changes
        </button>
    </form>
</div>
<%
} else {
%>
<h3>No data found</h3>
<%
    }

%>

<div class="back-link">
    <a href="ShowMedical.jsp" class="btn btn-secondary">
        Back to Medical Stores
    </a>
</div>

<script>
    function validateForm()
    {
        let Storename = document.getElementById("txt1").value.trim();
        let OwnerName = document.getElementById("txt2").value.trim();
        let LicenseNo = document.getElementById("txt3").value.trim();
        let address = document.getElementById("txt4").value.trim();
        let contact = document.getElementById("txt5").value.trim();
        let contactPattern = /^[6-9][0-9]{9}$/;

        if (Storename === "" || Storename === null)
        {
            alert("Enter Store Name");
            document.getElementById("txt1").focus();
            return false;
        }

        if (Ownername === "" || Ownername === null)
        {
            alert("Enter Owner Name");
            document.getElementById("txt2").focus();
            return false;
        }

        if (check_alpha(Ownername) === false) {

            alert("Enter only Alaphabets");
            document.getElementById("txt2").select();
            return false;

        }

        if (LicenseNo === "" || LicenseNo === null)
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

        if (contact === "")
        {
            alert("Enter Contact");
            document.getElementById("txt5").focus();
            return false;
        }

        if (!contactPattern.test(contact))
        {
            alert("Enter Valid 10 Digit Contact Number");
            document.getElementById("txt5").focus();
            return false;
        }

        function check_alpha(str) {
            let f, pat;
            pat = /^[a-z A-Z]*$/;
            f = pat.test(str);
            return f;
        }

        return true;
    }
</script>

<%@include file="../admin/b2.jsp"%>