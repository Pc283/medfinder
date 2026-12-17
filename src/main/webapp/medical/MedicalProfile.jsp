<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<style>
    body{
        background: linear-gradient(135deg,#f8fffe,#eefaf7);
    }

    .profile-card{
        max-width:700px;
        margin:40px auto;
        background:white;
        padding:35px;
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

    .page-title{
        text-align:center;
        color:#198754;
        font-weight:bold;
        margin-bottom:25px;
    }

    .profile-icon{
        text-align:center;
        font-size:55px;
        margin-bottom:15px;
    }

    .form-label{
        font-weight:600;
        color:#444;
        margin-bottom:5px;
    }

    .form-control{
        border-radius:10px;
        padding:10px;
    }

    .email-box{
        background:#f8f9fa;
        padding:12px;
        border-radius:10px;
        border-left:4px solid #198754;
    }

    .save-btn{
        background:#198754;
        color:white;
        border:none;
        padding:14px 40px;
        border-radius:12px;
        font-weight:bold;
        font-size:18px;
        transition:0.3s;
        min-width:220px;
    }

    .save-btn:hover{
        transform:translateY(-2px);
        box-shadow:0 5px 15px rgba(25,135,84,0.3);
    }
</style>
<div class="profile-card">
    <div class="profile-icon"><i class="bi bi-person-circle"></i></div>
    <h1 class="page-title">Medical Profile</h1>

    <%        MyLib obj = new MyLib();
        Connection cn = obj.db_connect();

        String s1 = "select * from medicaldata where email=?";

        PreparedStatement p1 = cn.prepareStatement(s1);

        p1.setString(1, e1);

        ResultSet r1 = p1.executeQuery();

        if (r1.next()) {
            String StoreName, OwnerName, licenseNo, address, contact, email;
            StoreName = r1.getString("store_name");
            OwnerName = r1.getString("owner_name");
            licenseNo = r1.getString("license_no");
            address = r1.getString("address");
            contact = r1.getString("contact");
            email = r1.getString("email");

    %>
    <form method="post" action="MedicalProfile1.jsp" onsubmit="return validateForm()">

        <div class="mb-3">
            <label class="form-label">Store Name</label>
            <input type="text" class="form-control" name="storename" id="txt1" value="<%= StoreName%>" />
        </div>

        <div class="mb-3">
            <label class="form-label">Owner Name</label>
            <input type="text" class="form-control" name="ownername" id="txt2" value="<%= OwnerName%>" />
        </div>

        <div class="mb-3">
            <label class="form-label">License Number</label>
            <input type="text" class="form-control" name="licenseno" id="txt3" value="<%= licenseNo%>" />
        </div>

        <div class="mb-3">
            <label class="form-label">Address</label>
            <input type="text" class="form-control" name="address" id="txt4" value="<%= address%>" />
        </div>

        <div class="mb-3">
            <label class="form-label">Contact Number</label>
            <input type="text" class="form-control" name="contact" id="txt5" value="<%= contact%>" />
        </div>

        <div class="mb-3">
            <label class="form-label">Email Address</label>
            <div class="email-box">
                <%= email%>
            </div>
            <input type="hidden"
                   name="email"
                   value="<%=email%>" />
        </div>

        <div style="text-align:center; margin-top:35px;">
            <button type="submit" class="save-btn">
                Save Changes
            </button>
        </div>
    </form>
    <%
    } else {
    %>
    <h3>Unable to find data</h3>
    <%
        }
    %>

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

</div>

<%@include file="c2.jsp"%>