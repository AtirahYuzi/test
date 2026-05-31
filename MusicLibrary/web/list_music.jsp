<!DOCTYPE html>
<%@page import="java.sql.*" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Music Library</title>
    </head>

    <body>

        <h1>Music Library</h1>

        <!-- JSTL forwarded message -->
        <c:if test="${param.forwarded eq 'true'}">
            <p>No music found for the given search.</p>
        </c:if>

        <%
            //Check if the user is logged in by verifying the session
            if(session == null || session.getAttribute("username") == null){
                response.sendRedirect("login.jsp");
                return;
            }
        %>

        <table border="1">
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Artist</th>
                <th>Genre</th>
                <th>Year Released</th>
                <th>Action</th>
            </tr>

            <%
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;

                try{
                    conn = DriverManager.getConnection(
                        "jdbc:derby://localhost:1527/MusicLibraryDB",
                        "app",
                        "app"
                    );

                    String query ="SELECT * FROM Music";
                    stmt = conn.prepareStatement(query);
                    rs = stmt.executeQuery();

                    while(rs.next()){
            %>

                        <tr>
                            <td><%= rs.getInt("id") %></td>
                            <td><%= rs.getString("title") %></td>
                            <td><%= rs.getString("artist") %></td>
                            <td><%= rs.getString("genre") %></td>
                            <td><%= rs.getInt("yearReleased") %></td>
                            <td>
                                <a href="edit_music.jsp?id=<%= rs.getInt("id")
                                %>">Edit</a>
                            </td>
                        </tr>

            <%
                    }

                } catch(SQLException e){
                    out.println("Error retrieving music records: " + e.getMessage());
                } finally{
                    if(rs != null) rs.close();
                    if(stmt != null) stmt.close();
                    if(conn != null) conn.close();
                }
            %>

        </table>

        <br>
        <a href="add_music.jsp">Add New Music</a>
        <a href="logout.jsp">Logout</a>

    </body>
</html>