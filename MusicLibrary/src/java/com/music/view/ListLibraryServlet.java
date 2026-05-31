package com.music.view;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Collections;
import java.util.Comparator;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.music.model.MusicItem;

public class ListLibraryServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {

            // Create music list
            List<MusicItem> musics = new ArrayList<>();

            musics.add(new MusicItem("Cardigan", "2020", "Indie Folk", "Taylor Swift"));
            musics.add(new MusicItem("Someone Like You", "2021", "Pop/Soul", "Adele"));
            musics.add(new MusicItem("Fight Song", "2015", "Pop", "Rachel Platten"));

            // SORTING FEATURE
            String sortBy = request.getParameter("sort");

            if ("year".equals(sortBy)) {
                Collections.sort(musics, new Comparator<MusicItem>() {
                    public int compare(MusicItem a, MusicItem b) {
                        return a.getYear().compareTo(b.getYear());
                    }
                });

            } else if ("artist".equals(sortBy)) {
                Collections.sort(musics, new Comparator<MusicItem>() {
                    public int compare(MusicItem a, MusicItem b) {
                        return a.getArtist().compareToIgnoreCase(b.getArtist());
                    }
                });
            }

            // HTML OUTPUT
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Music Library</title>");
            out.println("</head>");
            out.println("<body>");

            out.println("<h1>My Music Library</h1>");

            out.println("<p>Total Musics: <b>" + musics.size() + "</b></p>");

            // Sorting links (optional but good for marks)
            out.println("<p>");
            out.println("<a href='list_library.view?sort=year'>Sort by Year</a> | ");
            out.println("<a href='list_library.view?sort=artist'>Sort by Artist</a>");
            out.println("</p>");

            // Table
            out.println("<table border='1' cellspacing='0' cellpadding='5'>");
            out.println("<tr>");
            out.println("<th>TITLE</th>");
            out.println("<th>YEAR</th>");
            out.println("<th>GENRE</th>");
            out.println("<th>ARTIST</th>");
            out.println("</tr>");

            Iterator<MusicItem> iterator = musics.iterator();

            while (iterator.hasNext()) {
                MusicItem music = iterator.next();

                out.println("<tr>");
                out.println("<td>" + music.getTitle() + "</td>");
                out.println("<td>" + music.getYear() + "</td>");
                out.println("<td>" + music.getGenre() + "</td>");
                out.println("<td>" + music.getArtist() + "</td>");
                out.println("</tr>");
            }

            out.println("</table>");

            out.println("</body>");
            out.println("</html>");

        } finally {
            out.close();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}