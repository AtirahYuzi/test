<%-- 
    Document   : result_music
    Created on : May 19, 2026, 9:06:58 AM
    Author     : Atirah
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Results</title>
</head>
<body>

<h2>Search Results</h2>

<%
    String title = request.getParameter("title");
    String artist = request.getParameter("artist");
    String genre = request.getParameter("genre");
    String yearFrom = request.getParameter("yearFrom");
    String yearTo = request.getParameter("yearTo");

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    try {
        conn = DriverManager.getConnection(
            "jdbc:derby://localhost:1527/MusicLibraryDB",
            "app",
            "app"
        );

        String sql = "SELECT * FROM Music WHERE 1=1";

        if(title != null && !title.isEmpty()){
            sql += " AND title LIKE ?";
        }

        if(artist != null && !artist.isEmpty()){
            sql += " AND artist LIKE ?";
        }

        if(genre != null && !genre.isEmpty()){
            sql += " AND genre = ?";
        }

        if(yearFrom != null && !yearFrom.isEmpty()){
            sql += " AND yearReleased >= ?";
        }

        if(yearTo != null && !yearTo.isEmpty()){
            sql += " AND yearReleased <= ?";
        }

        stmt = conn.prepareStatement(sql);

        int index = 1;

        if(title != null && !title.isEmpty()){
            stmt.setString(index++, "%" + title + "%");
        }

        if(artist != null && !artist.isEmpty()){
            stmt.setString(index++, "%" + artist + "%");
        }

        if(genre != null && !genre.isEmpty()){
            stmt.setString(index++, genre);
        }

        if(yearFrom != null && !yearFrom.isEmpty()){
            stmt.setInt(index++, Integer.parseInt(yearFrom));
        }

        if(yearTo != null && !yearTo.isEmpty()){
            stmt.setInt(index++, Integer.parseInt(yearTo));
        }

        rs = stmt.executeQuery();

%>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Artist</th>
        <th>Genre</th>
        <th>Year Released</th>
    </tr>

<%
        while(rs.next()){
%>

    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("title") %></td>
        <td><%= rs.getString("artist") %></td>
        <td><%= rs.getString("genre") %></td>
        <td><%= rs.getInt("yearReleased") %></td>
    </tr>

<%
        }

    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    } finally {
        if(rs != null) rs.close();
        if(stmt != null) stmt.close();
        if(conn != null) conn.close();
    }
%>

</table>

</body>
</html>