<%-- 
    Document   : logout
    Created on : May 19, 2026, 9:38:13 AM
    Author     : Atirah
--%>

<%
session.invalidate();
response.sendRedirect("index.html");
%>
