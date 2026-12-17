<%@include file="c1.jsp"%>    
<style>
    body{
        background:linear-gradient(135deg,#f8fffe,#eefaf7);
    }

    .medicine-card{
        max-width:700px;
        margin:40px auto;
        background:white;
        padding:35px;
        border-radius:20px;
        box-shadow:0 10px 30px rgba(0,0,0,0.12);
        animation:floatCard 4s ease-in-out infinite;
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
        margin-bottom:30px;
    }

    .form-group{
        margin-bottom:20px;
    }

    .form-group label{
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
        transition:0.3s;
    }

    .form-control:focus{
        border-color:#198754;
        box-shadow:0 0 8px rgba(25,135,84,0.2);
        outline:none;
    }

    .btn-area{
        text-align:center;
        margin-top:30px;
    }

    .btn{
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

    .btn:hover{
        transform:translateY(-2px);
        box-shadow:0 5px 15px rgba(25,135,84,0.3);
    }
</style>
<div class="medicine-card">
    <h1 class="page-title">Add Medicine</h1>

    <form method="post" action="AddMedicine1.jsp" onsubmit="return validateForm()">

        <div class="form-group">
            <label>Medicine Name</label>
            <input class="form-control" type="text" name="medname" id="txt2" placeholder="Enter Medicine Name"/>
        </div>

        <div class="form-group">
            <label>Medicine Type</label>
            <input class="form-control" type="text" name="medtype" id="txt3" placeholder="Enter Medicine Type"/>
        </div>

        <div class="form-group">
            <label>Medicine Company</label>
            <input class="form-control" type="text" name="company" id="txt4" placeholder="Enter Medicine Company"/>
        </div>

        <div class="form-group">
            <label>License Number</label>
            <input class="form-control" type="text" name="medlno" id="txt5" placeholder="Enter License Number"/>
        </div>

        <div class="form-group">
            <label>Details</label>
            <input class="form-control" type="text" name="details" id="txt6" placeholder="Enter Details"/>
        </div>

        <div class="form-group">
            <label>Unit Price</label>
            <input class="form-control" type="text" name="unitprice" id="txt7" placeholder="Enter Unit Price"/>
        </div>


        <div class="btn-area">
            <button type="submit" class="btn">Add Medicine</button>
        </div>
        
    </form>
</div>

    <script>
       
    function check_price(str)
            {
                let pat = /^\d+(\.\d{1,2})?$/;
                return pat.test(str);
            }
            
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
    <%@include file="c2.jsp"%>    