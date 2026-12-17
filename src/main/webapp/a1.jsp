<%@page import="java.sql.*" %>
<html>
    <head>
        <link href="https://cdn.jsdelivr.net/npm/bootswatch@5.3.8/dist/minty/bootstrap.min.css" rel="stylesheet"/>
        <script src="bootstrap-5.3.5-dist/js/bootstrap.bundle.min.js"></script>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <style>

            body{
                background:#f8f9fa;
            }

            /* NAVBAR BASE */
            .navbar{
                min-height: 100px;
                box-shadow: 0 4px 20px rgba(0,0,0,0.15);
                padding: 0 25px;
            }


            /* BRAND */
            .navbar-brand{
                font-size: 40px;
                font-weight: 700;
                letter-spacing: 1px;
                transition: 0.3s;
            }

            .navbar-brand:hover{
                transform: scale(1.05);
            }


            /* NAV LINKS */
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


            /* hover underline animation */
            .nav-link::after{
                content:"";
                position:absolute;
                left:0;
                bottom:-4px;
                width:0%;
                height:2px;
                background:white;
                transition:0.3s;
            }

            .nav-link:hover::after{
                width:100%;
            }



            /* ACTIVE LINK */
            .nav-link.active{
                font-weight:600;
            }

            /* RIGHT SPACING FEEL */
            .navbar-nav{
                margin-left:auto;
            }

            /* HOVER GLOW EFFECT ON NAVBAR */
            .navbar:hover{
                box-shadow:0 6px 25px rgba(0,0,0,0.18);
            }

            /* MOBILE TOGGLE BUTTON */
            .navbar-toggler{
                border:none;
            }

            .navbar-toggler:focus{
                box-shadow:none;
            }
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
                <a class="navbar-brand" href="#">Portal</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarColor01" aria-controls="navbarColor01" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarColor01">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link active" href="index.jsp">Home
                                <span class="visually-hidden">(current)</span>
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Medical.jsp">Medical</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Login.jsp">Login</a>
                        </li>

                    </ul>

                </div>
            </div>
        </nav>

        <div class="container-fluid" style="min-height: 400px;">