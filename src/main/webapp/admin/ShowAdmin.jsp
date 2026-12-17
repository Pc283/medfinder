<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="b1.jsp"%>
<%@page import="java.util.ArrayList" %>
<%@page import="vgt.models.AdminModels" %>
<style>
    body{
        background:linear-gradient(135deg,#f8fffe,#eefaf7);
    }

    .page-title{
        text-align:center;
        color:#0d6efd;
        font-weight:bold;
        margin:30px 0;
    }

    .card{
        border:none !important;
        border-radius:20px;
        overflow:hidden;
    }

    .card-header{
        padding:18px;
    }

    .admin-card{
        border-left:6px solid #0d6efd;
        border-radius:18px;
        transition:0.3s;
        animation:floatCard 4s ease-in-out infinite;
    }

    .admin-card:hover{
        transform:translateY(-5px);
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

    .mb-1,.mb-0{
        font-weight:500;
        color:#212529;
    }

    .admin-name{
        color:#0d6efd;
        font-weight:bold;
        margin-bottom:15px;
    }

    .info-label{
        font-weight:600;
    }

    .card-body{
        padding:25px;
    }
</style>

<h1 class="page-title">Manage Admins</h1>

<div class="container mt-4">

    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <h3 class="mb-0 font-weight:600;">Admin Details</h3>
        </div>

        <div class="card-body">

            <%              
                int count = 0;
                ArrayList<AdminModels> data = AdminModels.getAdmins();
                for (int i = 0; i < data.size(); i++) {
                    count++;
                    AdminModels ad = data.get(i);
                    String name, address, contact, email;

                    name = ad.getName();
                    address = ad.getAddress();
                    contact = ad.getContact();
                    email = ad.getEmail();

            %>

            <!-- ? CARD -->
            <div class="card admin-card mb-4 shadow">
                <div class="card-body">

                    <h5 class="admin-name">
                        <%=name%>
                    </h5>

                    <p class="mb-1">
                        <i class="bi bi-geo-alt-fill text-success"></i>
                        <b>Address:</b> <%=address%>
                    </p>

                    <p class="mb-1">
                        <i class="bi bi-telephone-fill text-info"></i>
                        <b>Contact:</b> <%=contact%>
                    </p>

                    <p class="mb-0">
                        <i class="bi bi-envelope-fill text-danger"></i>
                        <b>Email:</b> <%=email%>
                    </p>

                </div>
            </div>

            <%
                }
            %>

            

        </div>
    </div>

</div>

<%@include file="b2.jsp"%>