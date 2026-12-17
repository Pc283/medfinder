<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<%@page import="java.util.ArrayList" %>
<%@page import="vgt.models.MedicalModels" %>

<style>
    body{
        background: linear-gradient(135deg,#f4fffb,#eefcf7);
        font-family: "Segoe UI", sans-serif;
    }

    .welcome-title{
        text-align:center;
        color:#198754;
        font-weight:700;
        margin:25px 0;
    }

    /* MAIN CARD */
    .medical-card{
        max-width:780px;
        margin:30px auto;
        background:#ffffff;
        border-radius:18px;
        padding:30px 35px;
        box-shadow:0 10px 25px rgba(25,135,84,0.12);
        border:1px solid #dff5ea;
        transition:0.2s ease;
    }

    .medical-card:hover{
        box-shadow:0 14px 30px rgba(25,135,84,0.16);
        border-color:#bfe8d6;
    }

    /* STORE NAME */
    .store-name{
        text-align:center;
        font-size:22px;
        font-weight:700;
        color:#157347;
        margin-bottom:25px;
        padding-bottom:12px;
        border-bottom:2px solid #e6f7ef;
    }

    /*  THIS IS THE KEY CHANGE */
    .info{
        padding:10px 0;
        font-size:15px;
        color:#333;
        border-bottom:1px solid #eef5f1;
    }

    /* remove last border */
    .info:last-of-type{
        border-bottom:none;
    }

    .info strong{
        color:#198754;
        font-weight:600;
        display:inline-block;
        width:160px;
    }

    /* BUTTONS */
    .action-buttons{
        display:flex;
        justify-content:center;
        margin-top:25px;
        gap:20px;
    }

    /* shared button style */
    .action-btn{
        border:none;
        padding:12px 22px ;
        font-size:14px;
        font-weight:600;
        cursor:pointer;
        transition:0.2s ease;
    }

    /* LEFT button (Edit Profile) */
    .action-buttons form:first-child .action-btn{
        background:#198754;
        color:white;
        border-radius:12px 12px 12px 12px;
    }

    /* RIGHT button (Change Password) */
    .action-buttons form:last-child .action-btn{
        background:#e9f8f1;
        color:#198754;
        border:1px solid #bfe8d6;
        border-left:none;
        border-radius:12px 12px 12px 12px;
        
    }

    /* hover */
    .action-btn:hover{
        transform:translateY(-2px);
    }

    /* optional: make hover feel connected */
    .action-buttons form:first-child .action-btn:hover{
        box-shadow:0 6px 15px rgba(25,135,84,0.25);
    }

    .action-buttons form:last-child .action-btn:hover{
        background:#dff5ea;
    }
</style>

<h2 class="welcome-title">Welcome Medical User</h2>

<%              
                int count = 0;
                ArrayList<MedicalModels> data = MedicalModels.getHome(e1);
                for (int i = 0; i < data.size(); i++) {
                    count++;
                    MedicalModels ad = data.get(i);
                    String storename,ownername,licenseno,contact,address,email;

                    storename = ad.getStorename();
                    ownername=ad.getOwnername();
                    licenseno=ad.getLicenseno();
                    address = ad.getAddress();
                    contact = ad.getContact();
                    email = ad.getEmail();

            %>
<div class="medical-Card">

    <h3 class="store-name"><%= storename%></h3>

    <div class="info">
        <strong>Store Name:</strong><%= storename%>
    </div>

    <div class="info">
        <strong>Owner Name:</strong><%= ownername%>
    </div>

    <div class="info">
        <strong>License Number:</strong><%= licenseno%>
    </div>

    <div class="info">
        <strong>Contact:</strong><%= contact%>
    </div>

    <div class="info">
        <strong>Address:</strong><%= address%>
    </div>

    <div class="info">
        <strong>Email:</strong><%= email%>
    </div>

    <%
        }

    %>
    <div class="action-buttons">
        <form method="post" action="MedicalProfile.jsp">
            <input type="hidden" name="email" value="<%=e1%>"/>
            <button type="submit" name="B1" class="action-btn">Edit Profile</button>
        </form>
            
        <form method="post" action="ChangePasswordMed.jsp">
            <input type="hidden" name="email" value="<%=e1%>"/>
            <button type="submit" name="B1" class="action-btn">Change Password</button>
        </form>
        
        


    </div>

</div>

<%@include file="c2.jsp"%>                    


