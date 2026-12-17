<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<style>
body{
    background: linear-gradient(135deg,#f8fffe,#eefaf7);
}

.delete-card{
    max-width:700px;
    margin:40px auto;
    background:white;
    padding:35px;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,0.12);
    animation: floatCard 4s ease-in-out infinite;
}

@keyframes floatCard{
    0%{transform:translateY(0);}
    50%{transform:translateY(-6px);}
    100%{transform:translateY(0);}
}

.page-title{
    text-align:center;
    color:#dc3545;
    font-weight:700;
    margin-bottom:25px;
}

.info-row{
    padding:12px 15px;
    margin-bottom:10px;
    background:#f8f9fa;
    border-radius:10px;
    border-left:4px solid #dc3545;
}

.info-row strong{
    color:#001540;
}

.btn-delete{
    display:block;
    width:220px;
    margin:25px auto 10px auto;
    padding:12px;
    border:none;
    border-radius:12px;
    background:#dc3545;
    color:white;
    font-size:18px;
    font-weight:600;
    transition:0.3s;
}

.btn-delete:hover{
    background:#bb2d3b;
    transform:translateY(-2px);
}

.back-link{
    display:block;
    width:180px;
    margin:20px auto;
    text-align:center;
    text-decoration:none;
    background:#0d6efd;
    color:white;
    padding:10px;
    border-radius:10px;
    transition:0.3s;
}

.back-link:hover{
    background:#0b5ed7;
    color:white;
}

.no-data{
    max-width:500px;
    margin:50px auto;
    text-align:center;
    background:white;
    padding:30px;
    border-radius:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.1);
}
</style>

<h1 class="page-title">Delete Medicine Data</h1>

<%
    String med_id=request.getParameter("H1");
    
    MyLib obj=new MyLib();
    Connection cn=obj.db_connect();
    
    String s1="select * from medicine_data where medicine_id=?";
    
    
    PreparedStatement p1=cn.prepareStatement(s1);
    p1.setString(1, med_id);
    ResultSet r1=p1.executeQuery();
    
    
    
    if(r1.next() )
    {
        String med_name,med_type,company,med_lno,details,unit_price,email;
        med_id=r1.getString("medicine_id");
        med_name=r1.getString("med_name");
        med_lno=r1.getString("med_lno");
        med_type=r1.getString("med_type");
        company=r1.getString("company");
        email=r1.getString("email_of_medical");
        details=r1.getString("details");
        unit_price=r1.getString("unit_price");
%>
<div class="delete-card">
 
    <form onsubmit="return confirm('Do you really want to delete?')" method="post" action="DeleteMedicine1.jsp">
    
    <input type="hidden" name="medicineid" value="<%=med_id%>"/>
    
<div class="info-row"><strong>Medicine ID:</strong> <%=med_id%></div>

<div class="info-row"><strong>Medicine Name:</strong> <%=med_name%></div>

<div class="info-row"><strong>License No:</strong> <%=med_lno%></div>

<div class="info-row"><strong>Medicine Type:</strong> <%=med_type%></div>

<div class="info-row"><strong>Company:</strong> <%=company%></div>

<div class="info-row"><strong>Email:</strong> <%=email%></div>

<div class="info-row"><strong>Details:</strong> <%=details%></div>

<div class="info-row"><strong>Unit Price:</strong> <%=unit_price%></div>
    
    <button type="submit" class="btn-delete">Delete Data</button>
</form>
<%
    }
    else
    {
%>
<div class="no-data">
    <h3>No data found</h3>
</div>

</div>
<%
    }
%>
<a href="ShowMedicine.jsp" class="back-link">
    Back
</a>

<%@include file="c2.jsp"%>