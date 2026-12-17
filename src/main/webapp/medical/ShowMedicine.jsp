<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<%@page import="java.util.ArrayList" %>
<%@page import="vgt.models.MedicineModels" %>
<style>
    body{
        background:linear-gradient(135deg,#f8fffe,#eefaf7);
    }

    .page-title{
        text-align:center;
        color:#198754;
        font-weight:bold;
        margin:30px 0;
    }

    .medicine-details{
        max-width:750px;
        margin:25px auto;
        background:white;
        padding:25px 30px;
        border-radius:20px;
        box-shadow:0 8px 25px rgba(0,0,0,0.10);
        border-left:6px solid #198754;
        animation:floatCard 4s ease-in-out infinite;
    }

    @keyframes floatCard{
        0%{
            transform:translateY(0);
        }
        50%{
            transform:translateY(-4px);
        }
        100%{
            transform:translateY(0);
        }
    }

    .medicine-details p{
        margin:12px 0;
        font-size:16px;
        display:flex;
        align-items:flex-start;
    }

    .medicine-details label{
        font-weight:bold;
        color:#198754;
        width:140px;
        flex-shrink:0;
    }

    .btn-area{
        max-width:750px;
        margin:0 auto 30px;
        text-align:center;
    }

    .btn{
        border:none;
        padding:10px 28px;
        margin:5px;
        border-radius:10px;
        font-size:16px;
        font-weight:bold;
        transition:0.3s;
        cursor:pointer;
    }

    .edit-btn{
        background:#198754;
        color:white;
    }

    .edit-btn:hover{
        transform:translateY(-2px);
        box-shadow:0 5px 15px rgba(25,135,84,0.3);
        color:#159895;
    }

    .delete-btn{
        background:#dc3545;
        color:white;
    }

    .delete-btn:hover{
        transform:translateY(-2px);
        box-shadow:0 5px 15px rgba(220,53,69,0.3);
        color:#159895;
    }
    
    .competition-btn{
        background:black;
        color:white;
    }

    .competition-btn:hover{
        transform:translateY(-2px);
        box-shadow:0 5px 15px rgba(220,53,69,0.3);
        color:#159895;
    }
    
</style>

<h1 class="page-title">Manage Medicines</h1>
<%              
                int count = 0;
               
                
                ArrayList<MedicineModels> data = MedicineModels.getMedicine(e1);
                for (int i = 0; i < data.size(); i++) {
                    count++;
                    MedicineModels ad = data.get(i);
                    String medicineid,medname, medtype,company,medlno,details,unitprice,email;


                    medicineid=ad.getMedicineid();
                    medname=ad.getMedname();
                    medtype=ad.getMedtype();
                    company = ad.getCompany();
                    medlno = ad.getMedlno();
                    details = ad.getDetails();
                    unitprice=ad.getUnitprice();
                    email=ad.getEmail();

            %>
<div class="medicine-details">

    <p>
        <label>Medicine Id:</label> <%=medicineid%>
    </p>
    <p>
        <label>Medicine Name:</label> <%=medname%>
    </p>

    <p>
        <label>Type:</label> <%=medtype%>
    </p>

    <p>
        <label>Company:</label> <%=company%>
    </p>

    <p>
        <label>License No:</label> <%=medlno%>
    </p>

    <p>
        <label>Details:</label> <%=details%>
    </p>

    <p>
        <label>Unit Price:</label> <%=unitprice%>
    </p>

    <p>
        <label>Email:</label> <%=email%>
    </p>

</div>

<form method="post" action="EditMedicine.jsp">
    <input type="hidden" name="H1" value="<%= medicineid%>">

    <div class="btn-area">
        <button type="submit" name="B1" class="btn edit-btn">Edit Medicine</button>
    </div>
</form>

<form method="post" action="DeleteMedicine.jsp">
    <input type="hidden" name="H1" value="<%= medicineid%>">

    <div class="btn-area">
        <button type="submit" name="B1" class="btn delete-btn">Delete Medicine</button>
    </div>
</form>  

<form method="post" action="Competition.jsp">
    <input type="hidden" name="H1" value="<%= medname%>">
    <input type="hidden" name="H2" value="<%= unitprice%>">
    <input type="hidden" name="H3" value="<%= email%>">

    <div class="btn-area">
        <button type="submit" class="btn competition-btn"> Competition</button>
    </div>
</form>
<%
    }
%>

<%@include file="c2.jsp"%>
