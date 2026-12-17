<%@page import="java.sql.*" %>
<%
    //check the session
    session = request.getSession(false);
    if (session == null) {
        response.sendRedirect("../AuthError.jsp");
    }
    String e1 = "", ut = "";
    try {
        e1 = session.getAttribute("email").toString();
        ut = session.getAttribute("usertype").toString();
        if (ut.equalsIgnoreCase("admin") == false) {
            response.sendRedirect("../AuthError.jsp");
        }
    } catch (NullPointerException e) {
        response.sendRedirect("../AuthError.jsp");
    }

%>

<html>
    <head>
        <link href="https://cdn.jsdelivr.net/npm/bootswatch@5.3.8/dist/minty/bootstrap.min.css" rel="stylesheet"/>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <style>
            body {
                font-weight: 500;
                color: #212529;
            }

            .card {
                border-radius: 12px;
            }

            h1, h2, h3, h4, h5 {
                font-weight: 600;
            }

            .form-label {
                font-weight: 500;
                color: #212529;
            }

            .btn btn-success w-100 {
                font-weight: 400;
            }
        </style>
        <style>
            body{
                background-color:#f8f9fa;
                font-weight: 400;
                color: #212529;
            }
            .Admin-Card{
                max-width:700px;
                margin:40px auto;
                padding:30px;
                border-radius:20px;
                background:white;
                box-shadow:0 8px 25px rgba(0,0,0,0.15);
            }

            .info{
                padding:12px;
                margin:10px 0;
                border-radius:10px;
                background:#f8f9fa;
            }

            .profile-icon{
                font-size:80px;
                color:#78c2ad;
                margin-bottom:15px;
            }

            .Admin-Card{
                transition:0.3s;
            }

            .Admin-Card:hover{
                transform:translateY(-5px);
            }

            .btn{
                border-radius:10px;
            }


            .card{
                border:none;
                border-radius:20px;
            }

            .form-control{
                border-radius:10px;
            }
        </style>

        <style>

            /* Premium Navbar */

            .navbar{
                min-height: 100px;
                box-shadow: 0 4px 20px rgba(0,0,0,0.15);
                padding: 0 25px;
            }

            .navbar-brand{
                font-size: 28px;
                font-weight: 700;
                letter-spacing: 1px;
                transition: 0.3s;
            }

            .navbar-brand:hover{
                transform: scale(1.05);
            }

            .navbar-nav{
                margin-left: auto;
            }

            .nav-link{
                font-size: 18px;
                font-weight: 500;
                margin: 0 8px;
                border-radius: 10px;
                padding: 10px 16px !important;
                transition: all 0.3s ease;
                font-weight:bold;
                
            }

            .nav-link:hover{
                background: rgba(255,255,255,0.15);
                transform: translateY(-2px);
            }

            .nav-link.active{
                background: rgba(255,255,255,0.18);
                border-radius: 10px;
            }

            .dropdown-menu{
                border: none;
                border-radius: 15px;
                padding: 10px;
                box-shadow: 0 8px 25px rgba(0,0,0,0.15);
                animation: dropdownFade 0.25s ease;
            }

            .dropdown-item{
                border-radius: 10px;
                padding: 10px 15px;
                transition: 0.3s;
            }

            .dropdown-item:hover{
                background-color: #78c2ad;
                color: white;
                transform: translateX(5px);
            }

            @keyframes dropdownFade{
                from{
                    opacity:0;
                    transform:translateY(-10px);
                }
                to{
                    opacity:1;
                    transform:translateY(0);
                }
            }

            /* Floating effect */

            .navbar{
                animation: navbarGlow 4s ease-in-out infinite;
            }

            @keyframes navbarGlow{
                0%{
                    box-shadow: 0 4px 20px rgba(0,0,0,0.12);
                }
                50%{
                    box-shadow: 0 6px 28px rgba(120,194,173,0.35);
                }
                100%{
                    box-shadow: 0 4px 20px rgba(0,0,0,0.12);
                }
            }

        </style>
    </head>
    <body>      

        <nav class="navbar navbar-expand-lg bg-primary" data-bs-theme="dark">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">Medical Store Management</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarColor01" aria-controls="navbarColor01" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse    " id="navbarColor01">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link " href="../admin/AdminHome.jsp">Home
                                
                            </a>
                        </li>

                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">Admin</a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="../admin/AdminReg.jsp">Add Admin</a>
                                <a class="dropdown-item" href="../admin/ShowAdmin.jsp">Show Admin</a>   

                            </div>
                        </li>

                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">Medical</a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="../medical/MedicalReg.jsp">Add Medical Store</a>
                                <a class="dropdown-item" href="../medical/ShowMedical.jsp">Manage Medical Stores</a>   
                            </div>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="../LogOut.jsp">Logout</a>
                        </li>


                    </ul>
                </div>
            </div>
        </nav>

        <div class="container-fluid" style="min-height: 400px;">