<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<style>
    body{
        background:linear-gradient(135deg,#f8fffe,#eefaf7);
    }

    .main{
        max-width:750px;
        margin:40px auto;
    }

    .edit-card{
        background:white;
        padding:35px;
        border-radius:20px;
        box-shadow:0 10px 30px rgba(0,0,0,0.12);
        animation:floatCard 4s ease-in-out infinite;
    }

    @keyframes floatCard{
        0%{
            transform:translateY(0);
        }
        50%{
            transform:translateY(-5px);
        }
        100%{
            transform:translateY(0);
        }
    }

    .page-title{
        text-align:center;
        color:#198754;
        font-weight:bold;
        margin-bottom:25px;
    }

    .form-group{
        margin-bottom:18px;
    }

    .form-group label{
        display:block;
        font-weight:600;
        margin-bottom:8px;
        color:#198754;
    }

    .form-control{
        width:100%;
        padding:12px;
        border:1px solid #ced4da;
        border-radius:10px;
        transition:0.3s;
    }

    .form-control:focus{
        border-color:#198754;
        box-shadow:0 0 8px rgba(25,135,84,0.2);
        outline:none;
    }

    .readonly-box{
        background:#e8f5e9;
        font-weight:bold;
    }

    .save-btn{
        display:block;
        margin:30px auto 0;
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

    .save-btn:hover{
        transform:translateY(-2px);
        box-shadow:0 5px 15px rgba(25,135,84,0.3);
    }

    .back-btn{
        display:block;
        width:220px;
        text-align:center;
        margin:25px auto;
        text-decoration:none;
        background:#6c757d;
        color:white;
        padding:12px;
        border-radius:12px;
        font-weight:bold;
    }

    .back-btn:hover{
        color:white;
    }

    .error{
        text-align:center;
        background:#f8d7da;
        color:#842029;
        padding:20px;
        border-radius:12px;
        font-weight:bold;
    }
</style>

<body>
    <div class="main">
        <div class="edit-card">

            <h1 class="page-title">Edit Medicine</h1>

            <%               
                String medicine_id = request.getParameter("H1");

                MyLib obj = new MyLib();
                Connection cn = obj.db_connect();

                String s1 = "select * from medicine_data where medicine_id=?";

                PreparedStatement p1 = cn.prepareStatement(s1);
                p1.setString(1, medicine_id);
                ResultSet r1 = p1.executeQuery();

                if (r1.next()) {
                    String med_id, med_name, med_type, company, med_lno, details, unit_price, email_of_medical;
                    med_id = r1.getString("medicine_id");
                    med_name = r1.getString("med_name");
                    med_lno = r1.getString("med_lno");
                    med_type = r1.getString("med_type");
                    company = r1.getString("company");
                    email_of_medical = r1.getString("email_of_medical");
                    details = r1.getString("details");
                    unit_price = r1.getString("unit_price");

            %>
            <form method="post" action="EditMedicine1.jsp" onsubmit="return validateForm()">

                <div class="form-group">
                    <label>Medicine ID</label>
                    <input class="form-control readonly-box" type="text" readonly name="medicineid" value="<%=med_id%>"/>
                </div>

                <div class="form-group">
                    <label>Medicine Name</label>
                    <input class="form-control" type="text" name="medname" id="txt2" value="<%=med_name%>"/>
                </div>

                <div class="form-group">
                    <label>Type</label>
                    <input class="form-control" type="text" name="medtype" id="txt3" value="<%=med_type%>"/>
                </div>

                <div class="form-group">
                    <label>Company</label>
                    <input class="form-control" type="text" name="company" id="txt4" value="<%=company%>"/>
                </div>

                <div class="form-group">
                    <label>License No</label>
                    <input class="form-control" type="text" name="medlno" id="txt5" value="<%=med_lno%>"/>
                </div>

                <div class="form-group">
                    <label>Details</label>
                    <input class="form-control" type="text" name="details" id="txt6" value="<%=details%>"/>
                </div>

                <div class="form-group">
                    <label>Unit Price</label>
                    <input class="form-control" type="text" name="unitprice" id="txt7" value="<%=unit_price%>"/>
                </div>

                <button type="submit" class="save-btn">Save Changes</button>
            </form>

            <%
            } else {
            %>
            <div class="error">
                No data found
            </div>
            <%
                }
            %>

            <a href="ShowMedicine.jsp" class="back-btn">
                Continue
            </a>
        </div>

        <script>
            
            function validateForm()
            {
                let medicinename = document.getElementById("txt2").value.trim();
                let medicinetype = document.getElementById("txt3").value.trim();
                let company = document.getElementById("txt4").value.trim();
                let licenseno = document.getElementById("txt5").value.trim();
                let details = document.getElementById("txt6").value.trim();
                let unitprice = document.getElementById("txt7").value.trim();

                if (medicinename === "")
                {
                    alert("Enter Medicine Name");
                    document.getElementById("txt2").focus();
                    return false;
                }

                if (medicinetype === "")
                {
                    alert("Enter Medicine type");
                    document.getElementById("txt3").focus();
                    return false;
                }

                
                if (company === "")
                {
                    alert("Enter Company Name");
                    document.getElementById("txt4").focus();
                    return false;
                }

                if (licenseno === "")
                {
                    alert("Enter License Number");
                    document.getElementById("txt5").focus();
                    return false;
                }


                if (details === "")
                {
                    alert("Enter Details");
                    document.getElementById("txt6").focus();
                    return false;
                }

                if (unitprice === "")
                {
                    alert("Enter Unit Price");
                    document.getElementById("txt7").focus();
                    return false;
                }

                if (check_price(unitprice) === false)
                {
                    alert("Enter Valid Unit Price");
                    document.getElementById("txt7").select();
                    return false;
                }

                if (parseFloat(unitprice) <= 0)
                {
                    alert("Price must be greater than zero.");
                    document.getElementById("txt7").select();
                    return false;
                }


                return true;
            }
        </script>
    </div>
    <%@include file="c2.jsp"%>


