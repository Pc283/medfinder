<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="c1.jsp"%>
<style>
    body{
        background:linear-gradient(135deg,#f4fffb,#eefcf7);
    }

    .page-title{
        text-align:center;
        color:#198754;
        font-weight:bold;
        margin:30px 0;
    }

    .competition-grid{
        max-width:1200px;
        margin:auto;
    }

    .competition-card{
        background:white;
        border-radius:16px;

        padding:16px 18px;     /* reduced from 20+ */

        border:2px solid #d8f0e5;   /* gives definition */

        box-shadow:
            0 4px 12px rgba(25,135,84,0.08);

        height:100%;

        transition:all 0.2s ease;
    }

    .competition-card:hover{
        border-color:#20c997;

        box-shadow:
            0 8px 18px rgba(25,135,84,0.15);
    }

    .store-title{
        color:#198754;
        font-size:26px;
        font-weight:700;

        padding-bottom:8px;
        margin-bottom:12px;

        border-bottom:1px solid #e7f6ef;
    }

    .info{
        margin:15px 0;
        color:#444;
    }

    .info strong{
        color:#198754;
    }

    .price-badge{
        display:inline-block;
        background:#198754;
        color:white;
        padding:6px 12px;
        border-radius:20px;
        font-size:13px;
        font-weight:bold;
    }

    .status-badge{
        display:inline-block;
        padding:6px 12px;
        border-radius:20px;
        color:white;
        font-size:13px;
        font-weight:bold;
    }

    .cheaper{
        background:#dc3545;
    }

    .higher{
        background:#198754;
    }

    .same{
        background:#6c757d;
    }

    .no-data{
        max-width:650px;
        margin:40px auto;
        background:white;
        padding:30px;
        border-radius:18px;
        text-align:center;
        box-shadow:0 5px 15px rgba(0,0,0,0.08);
    }

    .back-btn{
        display:block;
        width:220px;
        margin:30px auto;
        text-align:center;
        text-decoration:none;
        background:#198754;
        color:white;
        padding:12px;
        border-radius:12px;
        font-weight:bold;
    }

    .back-btn:hover{
        background:#157347;
        color:white;
    }
    
</style>

<h1 class="page-title">Competition Analysis</h1>

<%    
    String med_name = request.getParameter("H1");
    String myPrice = request.getParameter("H2");

    if (myPrice == null || myPrice.equals("")) {
        myPrice = "0";
    }

    double ownPrice = Double.parseDouble(myPrice);

    MyLib obj=new MyLib();
    Connection cn=obj.db_connect();
    
    String sql = "select * from medicine_medical_vw where med_name=?";

    PreparedStatement p1 = cn.prepareStatement(sql);

    p1.setString(1, med_name);

    ResultSet r1 = p1.executeQuery();

    boolean found = false;


%>

<div class="container competition-grid">
    <div class="row">

        <%            
                while (r1.next()) {
                found = true;

                String store_name = r1.getString("store_name");
                String contact = r1.getString("contact");
                String address = r1.getString("address");

                double competitorPrice= Double.parseDouble(r1.getString("unit_price"));                        
                double diff= Math.abs(ownPrice - competitorPrice);
                        
                String badgeClass = "";
                String badgeText = "";

                if (competitorPrice < ownPrice) {
                    badgeClass = "cheaper";

                    badgeText=  + diff + " Cheaper Than You";
                            
                            
                } else if (competitorPrice > ownPrice) {
                    badgeClass = "higher";

                    badgeText
                            =  + diff
                            + " Higher Than You";
                } else {
                    badgeClass = "same";

                    badgeText
                            = "Same Price";
                }

        %>

        <div class="col-md-6 mb-3">


            <div class="competition-card">

                <div class="store-title">
                    <%=store_name%>
                </div>

                <div class="info">
                    <strong>Medicine:</strong>
                    <%=med_name%>
                </div>

                <div class="info">
                    <strong>Contact:</strong>
                    <%=contact%>
                </div>

                <div class="info">
                    <strong>Address:</strong>
                    <%=address%>
                </div>

                <div class="info">
                    <strong>Price:</strong>
                    <span class="price-badge">
                        <%=competitorPrice%>
                    </span>
                </div>

                <div class="info">
                    <strong>Difference:</strong>

                    <%=diff%>
                </div>

                <div class="info">
                    <strong>Status:</strong>
                    <span class="status-badge <%=badgeClass%>">
                        <%=badgeText%>
                    </span>
                </div>

            </div>


        </div>

        <%
            }
        %>

    </div>
</div>

<%
    if (!found) {
%>

<div class="no-data">
    <h3>No Competitors Found</h3>
    <p>
        No other medical store currently has
        <strong><%=med_name%></strong>.
    </p>
</div>

<%
    }
%>

<a href="ShowMedicine.jsp" class="back-btn">
    Back To Medicines
</a>

<%@include file="c2.jsp"%>
