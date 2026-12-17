<%@page import="pranjal.javaee.Medico.MyLib"%>
<%@page import="java.sql.*" %>
<%@page import="java.util.ArrayList" %>
<%@page import="vgt.models.LoginModels" %>

<%
String email,password;
email=request.getParameter("email");
password=request.getParameter("password");

if(email==null || password==null)
{
    response.sendRedirect("Login.jsp");
}
else
{
     MyLib obj=new MyLib();
    Connection cn=obj.db_connect();
    String s1="select * from logindata where email=? and password=?";
    
    PreparedStatement p1=cn.prepareStatement(s1);
    
    p1.setString(1, email);
    p1.setString(2, password);
    
    ResultSet r1=p1.executeQuery();
    
    if(r1.next())   //correct email and password
    {
        String ut=r1.getString("usertype");
        
        //create session
        
        session=request.getSession();
        session.setAttribute("email", email);
        session.setAttribute("usertype",ut);
        
        //send to page
        if(ut.equalsIgnoreCase("admin"))
        {
            response.sendRedirect("./admin/AdminHome.jsp");
        }
        else if(ut.equalsIgnoreCase("medical"))
        {
            response.sendRedirect("./medical/MedicalHome.jsp");
        }
    }
    else
    {
        response.sendRedirect("LoginError.jsp");
    }
}

%>