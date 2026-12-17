<%@page import="vgt.models.MedicalModels"%>
<%@page import="java.util.ArrayList"%>
<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="a1.jsp" %>
<jsp:useBean id="med" class="vgt.models.MedicalModels"/>
<jsp:setProperty name="med" property="*"/>
<style>
    #s1{
        position:absolute;
        width:100%;
        z-index:999;
    }

    .result-container{
        background:white;
        border-radius:0 0 15px 15px;
        overflow:hidden;
        box-shadow:0 10px 25px rgba(0,0,0,0.08);
        border:1px solid #d7f2ee;
        border-top:none;
    }

    .result-card{
        padding:12px 15px;
        cursor:pointer;
        transition:0.2s;
        border-bottom:1px solid #eef7f5;
    }

    .result-card:last-child{
        border-bottom:none;
    }

    .result-card:hover{
        background:#eafaf7;
    }

    .med-name{
        color:#0f766e;
        font-weight:700;
        font-size:15px;
    }

    .company-name{
        color:#64748b;
        font-size:12px;
        margin-top:3px;
    }
</style>

<style>
    body{
        background: linear-gradient(135deg, #f5fffd, #eefcf9);
    }

    h1{
        text-align:center;
        margin:25px 0;
        font-weight:700;
        color:#159895;
        letter-spacing:0.5px;
    }

    .search-box{
        max-width:650px;
        margin:20px auto;
    }

    .grid{
        display:grid;
        grid-template-columns:repeat(auto-fit, minmax(300px, 1fr));
        gap:22px;
        padding:20px;
        max-width:1200px;
        margin:auto;
    }

    /* Minty Glass Card */
    .card{
        background: rgba(255,255,255,0.75);
        backdrop-filter: blur(10px);
        border: 1px solid rgba(21,152,149,0.15);
        border-radius:18px;
        padding:18px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        transition: all 0.25s ease;
        position:relative;
        overflow:hidden;
    }

    .card::before{
        content:"";
        position:absolute;
        top:0;
        left:0;
        width:100%;
        height:4px;
        background: linear-gradient(90deg, #159895, #57c5b6);
    }

    .card:hover{
        transform: translateY(-6px);
        box-shadow: 0 12px 30px rgba(0,0,0,0.12);
    }

    .med-title{
        font-size:20px;
        font-weight:700;
        color:#0f766e;
        margin-bottom:12px;
        display:flex;
        align-items:center;
        gap:8px;
    }

    .badge-minty{
        display:inline-block;
        background:#d1f7f2;
        color:#0f766e;
        padding:4px 10px;
        border-radius:50px;
        font-size:12px;
        font-weight:600;
        margin-left:auto;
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

    .search-box .form-control{
        border-radius:12px;
        border:1px solid #bfeee7;
    }

    .search-box .btn{
        border-radius:12px;
        background:#159895;
        border:none;
    }

    .search-box .btn:hover{
        background:#0f766e;
    }

    #s1{
        position:absolute;
        width:100%;
        z-index:999;
    }

    .search-result{
        background:white;
        border-radius:0 0 15px 15px;
        overflow:hidden;
        box-shadow:0 10px 25px rgba(0,0,0,0.08);
        border:1px solid #d7f2ee;
        border-top:none;
    }

    .result-item{
        padding:12px 15px;
        cursor:pointer;
        transition:0.2s;
        color:#0f766e;
        font-weight:600;
    }

    .result-item:hover
    {
        background:#eafaf7;
    }

</style>

<h1>Find Your Medicine</h1>

<%
    String b1 = request.getParameter("B1");
    String medname = "";
    if (b1 != null) {
        medname = request.getParameter("T1");
    }
%>
<div class="search-box">


    <div class="position-relative">

        <input
            type="text"
            id="txt1"
            class="form-control"
            placeholder="Search medicine..."
            onkeyup="find_medicine(this.value)"
            autocomplete="off">

        <div id="s1"></div>

    </div>


</div>

<script>

    function find_medicine(str)
    {
        if (str.length === 0)
        {
            document.getElementById("s1").innerHTML = "";
            return;
        }

        var xmlhttp = new XMLHttpRequest();

        xmlhttp.onreadystatechange = function ()
        {
            if (xmlhttp.readyState === 4 && xmlhttp.status === 200)
            {
                document.getElementById("s1").innerHTML =
                        xmlhttp.responseText;
            }
        };

        xmlhttp.open(
                "GET",
                "find_med.jsp?q=" + encodeURIComponent(str),
                true
                );

        xmlhttp.send();
    }

</script>


<div class="grid">

    <%
        int count = 0;

        ArrayList<MedicalModels> data = MedicalModels.Index(medname);
        for (int i = 0; i < data.size(); i++) {
            count++;
            MedicalModels ad = data.get(i);            
            MedicalModels m = data.get(i);

            String mname = m.getMedname();
            String company = m.getCompany();
            String price = m.getUnitprice();
            String store_name = m.getStorename();
            String address = m.getAddress();
            String contact = m.getContact();
            String email=m.getEmail();

    %>


    <div class="card"
         onclick="window.location = 'MedicineDetails.jsp?med=<%=java.net.URLEncoder.encode(mname, "UTF-8")%>'"
         style="cursor:pointer;">

        <div class="med-title">
            <i class="bi bi-capsule"></i> <%=mname%>
            <span class="badge-minty">Available</span>
        </div>

        <div class="info"><span class="label">Company:</span> <%=company%></div>
        <div class="info"><span class="label">Price:</span> <%=price%></div>
        <div class="info"><span class="label">Store:</span> <%=store_name%></div>
        <div class="info"><span class="label">Address:</span> <%=address%></div>
        <div class="info"><span class="label">Contact:</span> <%=contact%></div>
    </div>

    <%
        }
    %>

</div>

<%@include file="a2.jsp"%>