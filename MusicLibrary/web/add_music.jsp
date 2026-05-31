<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Music</title>
</head>
<body>
    
<h2>Add Music Record</h2>

<form action="AddMusicServlet" method="post">

    Title:<input type="text" name="title"><br>
    Artist:<input type="text" name="artist"><br>
    Genre:<input type="text" name="genre"><br>
    Year Released:<input type="text" name="yearReleased"><br>
    
    <input type="submit" value="Add Music">

</form>

</body>
</html>