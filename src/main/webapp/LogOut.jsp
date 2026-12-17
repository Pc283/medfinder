<%@page import="java.sql.*"%>
<%
    //code to remove the session
    session=request.getSession(false);  //false->open only existing session
    if(session==null)
    {
        response.sendRedirect("Login.jsp");
    }
    else
    {
        try 
        {
            //remove session parameters
            session.getAttribute("email");
            session.getAttribute("usertype");
            //remove session
            session.invalidate();
            response.sendRedirect("Login.jsp");
            
        }
        catch(NullPointerException e)
        {
            response.sendRedirect("Login.jsp");
        }
    }


%>

<h1>Logout Successful</h1>

<h3>You have logged out successfully.</h3>

<p>
    <a href="Login.jsp">Login Again</a>
</p>
