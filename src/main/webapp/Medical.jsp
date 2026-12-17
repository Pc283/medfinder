<%@include file="a1.jsp"%>
<%@page import="java.util.ArrayList" %>
<%@page import="vgt.models.MedicalModels" %>

<style>
    body{
        background: linear-gradient(135deg, #f5fffd, #eefcf9);
        font-family: "Segoe UI", sans-serif;
    }

    .page-title{
        text-align:center;
        margin:25px 0;
        font-weight:700;
        color:#0f766e;
    }

    .grid{
        display:grid;
        grid-template-columns:repeat(auto-fit, minmax(320px, 1fr));
        gap:20px;
        padding:20px;
        max-width:1200px;
        margin:auto;
    }

    .card{
        background: rgba(255,255,255,0.75);
        backdrop-filter: blur(10px);
        border: 1px solid rgba(21,152,149,0.15);
        border-radius:18px;
        padding:20px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        transition: 0.25s ease;
        position:relative;
        overflow:hidden;
    }

    .card::before{
        content:"";
        position:absolute;
        top:0;
        left:0;
        width:100%;
        height:5px;
        background: linear-gradient(90deg, #159895, #57c5b6);
    }

    .card:hover{
        transform: translateY(-6px);
        box-shadow: 0 12px 30px rgba(0,0,0,0.12);
    }

    .store-title{
        font-size:20px;
        font-weight:700;
        color:#0f766e;
        margin-bottom:12px;
    }

    .info{
        margin:8px 0;
        font-size:14px;
        color:#334155;
    }

    .label{
        font-weight:600;
        color:#159895;
    }

    .badge-minty{
        display:inline-block;
        background:#d1f7f2;
        color:#0f766e;
        padding:4px 10px;
        border-radius:50px;
        font-size:12px;
        font-weight:600;
        margin-left:8px;
    }
    .grid{
    display:grid;
    grid-template-columns:repeat(auto-fit, minmax(420px, 1fr));
    gap:30px;
    padding:40px;
    max-width:1200px;
    margin:auto;
}

.store-title{
    font-size:24px;
    font-weight:800;
    color:#0f766e;
    margin-bottom:16px;
}

.info{
    margin:15px 0;
    font-size:16px;
    color:#334155;
}

.label{
    font-weight:700;
    color:#159895;
}

</style>

<div class="container mt-4">
    <h1 class="page-title"><i class="bi bi-hospital"></i> Medical Stores</h1>
</div>

            <div class="grid">
<%              
                int count = 0;
                ArrayList<MedicalModels> data = MedicalModels.getMedicals();
                for (int i = 0; i < data.size(); i++) {
                    count++;
                    MedicalModels ad = data.get(i);
                    String storename,ownername,licenseno, address, contact, email;

                    storename=ad.getStorename();
                    ownername=ad.getOwnername();
                    licenseno=ad.getLicenseno();
                    address = ad.getAddress();
                    contact = ad.getContact();
                    email = ad.getEmail();

            %>


    <div class="card">

        <div class="store-title">
            <i class="bi bi-hospital"></i> <%=storename%>
            <span class="badge-minty">Verified</span>
        </div>

        <div class="info"><span class="label">Owner:</span> <%=ownername%></div>
        <div class="info"><span class="label">License:</span> <%=licenseno%></div>
        <div class="info"><span class="label">Address:</span> <%=address%></div>
        <div class="info"><span class="label">Contact:</span> <%=contact%></div>

    </div>

<%
    }
%>

</div>

<%@include file="a2.jsp"%>