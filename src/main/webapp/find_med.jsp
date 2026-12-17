<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@page import ="java.sql.*" %>
<%@page import="java.util.ArrayList" %>
<%@page import="vgt.models.MedicalModels" %>
<div class="result-container">
<%              
                int count = 0;
                String medname = request.getParameter("q");
                ArrayList<MedicalModels> data = MedicalModels.searchMedicine(medname);
                for (int i = 0; i < data.size(); i++) {
                    count++;
                    MedicalModels ad = data.get(i);
                    String company;

                    medname=ad.getMedname();
                    company=ad.getCompany();

            %>

<div class="result-card"
     onclick="window.location='MedicineDetails.jsp?med=<%=java.net.URLEncoder.encode(medname,"UTF-8")%>'">

    <div class="med-name">
         <%=medname%>
    </div>

    <div class="company-name">
         <%=company%>
    </div>

</div>

<%
}
%>
</div>

