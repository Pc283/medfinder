<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="../admin/b1.jsp"%>

<h1>Delete Medical Store</h1>

<style>

    body{
        background-color:#f8f9fa;
    }

    h1{
        text-align:center;
        color:#212529;
        margin-top:20px;
        margin-bottom:30px;
        font-weight:600;
    }

    .f1{
        max-width:650px;
        margin:auto;
        padding:30px;
        background:white;
        border:none;
        border-radius:25px;
        box-shadow:0 4px 15px rgba(0,0,0,0.1);
    }

    p{
        margin-bottom:18px;
    }

    input[type=text],
    input[type=password]{
        width:100%;
        padding:10px 12px;
        border:1px solid #ced4da;
        border-radius:10px;
    }

    .btn{
        width:100%;
        padding:10px;
        border:none;
        border-radius:10px;
        font-size:16px;
        font-weight:600;
    }

    .back{
        text-decoration:none;
        font-weight:600;
    }

    .back:hover{
        text-decoration:underline;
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
<div class="card shadow border-0 rounded-5 f1">

    <div class="card-header bg-primary text-white text-center py-3 rounded-top-5">
        <h4 class="mb-0">Delete Medical Data</h4>
    </div>
    <div class="card-body">

        <form onsubmit="return confirm('Do you really want to delete this data?')" method="post" action="DeleteMedical1.jsp">

            <input type="hidden" name="email" value="<%= emailaddress%>" />

            <p>Store Name
                <input type="text" name="storename" value="<%= storename%>" />
            </p>

            <p>Owner Name
                <input type="text" name="ownername" value="<%= ownername%>" />
            </p>

            <p>License Number
                <input type="text" name="licenseno" value="<%= lno%>" />
            </p>

            <p>Address
                <input type="text" name="address" value="<%= address%>" />
            </p>

            <p>Contact Number
                <input type="text" name="contact" value="<%= contact%>" />
            </p>

            <p>E-mail Address
                <input readonly type="email" name="T6" value="<%= emailaddress%>" />
            </p>

            <p>Password
                <input type="password" name="password" value="<%= password%>" />
            </p>

            <button class="btn btn-primary" type="submit">
                Delete Medical Record
            </button>

        </form>
    </div>
</div><%
} else {
%>
<h3>No data found</h3>
<%
    }

%>

<h2>

    <div class="text-center mt-4">
        <a class="back btn btn-outline-secondary" href="ShowMedical.jsp">
            Back
        </a>
    </div>

</h2>
<%@include file="../admin/b2.jsp"%>