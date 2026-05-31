<%-- 
    Document   : edit_music
    Created on : May 18, 2026, 12:38:02 AM
    Author     : Atirah
--%>

<%@page import="java.sql.*" %>

<%
    // ================= GET ID FROM URL =================
    String id = request.getParameter("id");

    String title = "";
    String artist = "";
    String genre = "";
    int yearReleased = 0;

    // ================= DATABASE FETCH =================
    try {
        Connection conn = DriverManager.getConnection(
            "jdbc:derby://localhost:1527/MusicLibraryDB",
            "app",
            "app"
        );

        String sql = "SELECT * FROM Music WHERE id=?";

        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setInt(1, Integer.parseInt(id));

        ResultSet rs = stmt.executeQuery();

        if (rs.next()) {
            title = rs.getString("title");
            artist = rs.getString("artist");
            genre = rs.getString("genre");
            yearReleased = rs.getInt("yearReleased");
        }

        rs.close();
        stmt.close();
        conn.close();

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>

<html>
<head>
    <title>Edit Music</title>
</head>

<body>

<h2>Edit Music Record</h2>

<form action="EditMusicServlet" method="post">

    <!-- hidden ID -->
    <input type="hidden" name="id" value="<%= id %>">

    Title:
    <input type="text" name="title" value="<%= title %>">
    <br>

    Artist:
    <input type="text" name="artist" value="<%= artist %>">
    <br>

    Genre:
    <input type="text" name="genre" value="<%= genre %>">
    <br>

    Year Released:
    <input type="text" name="yearReleased" value="<%= yearReleased %>">
    <br><br>

    <input type="submit" value="Update Music">

</form>

<br>

<a href="list_music.jsp">Back to Music List</a>

</body>
</html>
