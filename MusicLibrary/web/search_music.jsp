<%-- 
    Document   : search_music
    Created on : May 19, 2026, 8:23:18 AM
    Author     : Atirah
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Music</title>
</head>
<body>

    <h1>Search Music Library</h1>

    <form action="result_music.jsp" method="get">

        <label>Title:</label>
        <input type="text" name="title">
        <br><br>

        <label>Artist:</label>
        <input type="text" name="artist">
        <br><br>

        <!-- Genre filter -->
        <label>Genre:</label>
        <select name="genre">
            <option value="">-- Select Genre --</option>
            <option value="Pop">Pop</option>
            <option value="Rock">Rock</option>
            <option value="Jazz">Jazz</option>
            <option value="Hip Hop">Hip Hop</option>
        </select>
        <br><br>

        <!-- Year range filter -->
        <label>Year From:</label>
        <input type="text" name="yearFrom">
        <br><br>

        <label>Year To:</label>
        <input type="text" name="yearTo">
        <br><br>

        <input type="submit" value="Search">

    </form>

</body>
</html> 
