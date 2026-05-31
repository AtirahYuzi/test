import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class EditMusicServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // ================= SESSION CHECK =================
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // ================= GET FORM DATA =================
        String id = request.getParameter("id");
        String title = request.getParameter("title");
        String artist = request.getParameter("artist");
        String genre = request.getParameter("genre");
        String yearReleased = request.getParameter("yearReleased");

        // ================= UPDATE DATABASE =================
        try {
            Connection conn = DriverManager.getConnection(
                "jdbc:derby://localhost:1527/MusicLibraryDB",
                "app",
                "app"
            );

            String sql = "UPDATE Music SET title=?, artist=?, genre=?, yearReleased=? WHERE id=?";

            PreparedStatement stmt = conn.prepareStatement(sql);

            stmt.setString(1, title);
            stmt.setString(2, artist);
            stmt.setString(3, genre);
            stmt.setInt(4, Integer.parseInt(yearReleased));
            stmt.setInt(5, Integer.parseInt(id));

            stmt.executeUpdate();

            stmt.close();
            conn.close();
            
            response.sendRedirect("list_music.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}