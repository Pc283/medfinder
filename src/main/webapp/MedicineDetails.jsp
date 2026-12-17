<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="a1.jsp"%>
<%@page import="java.util.ArrayList" %>
<%@page import="vgt.models.MedicalModels" %>

<style>

    body{
        background:linear-gradient(
            135deg,
            #f5fffd,
            #eefcf9);
    }

    .page-title{
        text-align:center;
        margin:25px 0;
        color:#159895;
        font-weight:700;
    }

    .grid{
        display:grid;
        grid-template-columns:
            repeat(auto-fit,minmax(320px,1fr));

        gap:20px;

        max-width:1200px;
        margin:auto;
        padding:20px;
    }

    .card{
        background:white;
        border-radius:18px;
        padding:20px;

        border:1px solid #d7f2ee;

        box-shadow:
            0 8px 20px rgba(0,0,0,0.08);

        transition:0.2s;
    }

    .card:hover{
        box-shadow:
            0 12px 25px rgba(21,152,149,0.15);
    }

    .med-title{
        color:#159895;
        font-size:20px;
        font-weight:bold;
        margin-bottom:15px;
    }

    .info{
        margin:8px 0;
    }

    .label{
        color:#159895;
        font-weight:600;
    }

    .compare-btn{
        background:#159895;
        color:white;
        border:none;
        padding:12px 25px;
        border-radius:12px;
        font-weight:bold;
        margin-top:20px;
    }

    .compare-btn:hover{
        background:#0f766e;
    }

</style>

<h1 class="page-title">
    Medicine Details
</h1>
                    <div class="grid">
<%
    int count = 0;
    String med = request.getParameter("med");
    ArrayList<MedicalModels> data = MedicalModels.getMedicineDetails(med);
    for (int i = 0; i < data.size(); i++) {
        count++;
        MedicalModels ad = data.get(i);
        String storename, ownername, licenseno, address, contact, email;

        storename = ad.getStorename();
        ownername = ad.getOwnername();
        licenseno = ad.getLicenseno();
        address = ad.getAddress();
        contact = ad.getContact();
        email = ad.getEmail();

%>


    <%        double ownPrice = Double.parseDouble(ad.getUnitprice());

        String medname = ad.getMedname();
        String company = ad.getCompany();
        String unitprice = ad.getUnitprice();
    %>

    <div class="card">

        <div class="med-title">
            <%=medname%>
        </div>

        <div class="info">
            <span class="label">Company:</span>
            <%=company%>
        </div>

        <div class="info">
            <span class="label">Price:</span>
            <%=unitprice%>
        </div>

        <div class="info">
            <span class="label">Store:</span>
            <%=storename%>
        </div>

        <div class="info">
            <span class="label">Address:</span>
            <%=address%>
        </div>

        <div class="info">
            <span class="label">Contact:</span>
            <%=contact%>
        </div>

        <form method="post" action="HomeCompetition.jsp">

            <input type="hidden"
                   name="H1"
                   value="<%=medname%>">

            <input type="hidden"
                   name="H2"
                   value="<%= ownPrice%>">

            <input type="hidden"
                   name="H3"
                   value="<%=email%>">

            <button type="submit"
                    class="compare-btn">

                Compare Competitors

            </button>

        </form>


    </div>
                   <%
    }
%>
</div>



<%@include file="a2.jsp"%>
