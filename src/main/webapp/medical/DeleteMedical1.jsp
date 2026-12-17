<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@include file="../admin/b1.jsp"%>
<jsp:useBean id="med" class="vgt.models.MedicalModels"/>
<jsp:setProperty name="med" property="*"/>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow border-0 rounded-5">

                <div class="card-header bg-primary text-white text-center py-3 rounded-top-5">
                    <h4 class="mb-0">Delete Medical Data</h4>
                </div>

                <div class="card-body text-center p-5">

                    <%           

                        //send data to table
                        int a = med.deleteMedical();
                        String msg = "Data not deleted";

                        if (a == 1) {
                            msg = "Data Deleted";
                        }

                        

                    %>

                    <div class="alert alert-info mb-3">
                        <h5 class="mb-0"><%=msg%></h5>
                    </div>

                    

                    <h2> <a href="ShowMedical.jsp" class="btn btn-primary px-4">
                            Continue
                        </a></h2>
                </div>
                <%@include file="../admin/b2.jsp"%>    