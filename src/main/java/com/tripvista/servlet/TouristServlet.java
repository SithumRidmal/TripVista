package com.tripvista.servlet;

import com.tripvista.modal.Tourist;
import com.tripvista.util.TouristDbUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/tourist")
public class TouristServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private TouristDbUtil touristDbUtil;

    @Override
    public void init() throws ServletException {
        touristDbUtil = new TouristDbUtil();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        try {
            if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                touristDbUtil.deleteTourist(id);
                response.sendRedirect("tourist");
            } else {
                List<Tourist> tourists = touristDbUtil.getAllTourists();
                request.setAttribute("tourists", tourists);
                request.getRequestDispatcher("/admin/admin-tourists.jsp").forward(request, response);
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("searchById".equals(action)) {
        	int idParam = Integer.parseInt(request.getParameter("id"));
            Tourist tourist = touristDbUtil.getTouristById(idParam); // Your DAO method

            response.setContentType("text/html;charset=UTF-8");
            PrintWriter out = response.getWriter();

            if (tourist != null) {
                out.println("<tr data-username='" + tourist.getUsername() + "' data-password='" + tourist.getPassword() + "'>");
                out.println("<td>" + tourist.getTid() + "</td>");
                out.println("<td>" + tourist.getFirstName() + " " + tourist.getLastName() + "</td>");
                out.println("<td>" + tourist.getEmail() + "</td>");
                out.println("<td>" + tourist.getMobileNumber() + "</td>");
                out.println("<td>" + tourist.getCountry() + "</td>");
                out.println("<td class='text-center'>");
                out.println("<button onclick='openEditModal(this)' class='updateBtn'><i class='fas fa-edit'></i></button>");
                out.println("<button class='removeBtn' onclick=\"confirmAction('tourist?action=delete&id=" + tourist.getTid() + "')\"><i class='fas fa-trash'></i></button>");
                out.println("</td>");
                out.println("</tr>");
            } else {
                out.println("<tr><td colspan='6'>No tourist found with ID: " + idParam + "</td></tr>");
            }
        }

        try {
            if ("update".equals(action)) {
                updateTourist(request, response);
            } else {
                createTourist(request, response);
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    private void createTourist(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        Tourist tourist = extractTouristFromRequest(request, true);
        touristDbUtil.register(tourist);
        response.sendRedirect("tourist");
    }

    private void updateTourist(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
    	Tourist tourist = extractTouristFromRequest(request, false);
        String password = request.getParameter("password");

        // Pass password to DBUtil if it's provided
        if (password != null && !password.trim().isEmpty()) {
            touristDbUtil.updateTourist(tourist, password); // updated method with password
        } else {
            touristDbUtil.updateTourist(tourist); // overloaded version without password
        }

        response.sendRedirect("tourist");
    }

    private Tourist extractTouristFromRequest(HttpServletRequest request, boolean isCreate) {
        Tourist tourist = new Tourist();

        if (!isCreate) {
            tourist.setTid(Integer.parseInt(request.getParameter("id")));
        }

        tourist.setFirstName(request.getParameter("firstName"));
        tourist.setLastName(request.getParameter("lastName"));
        tourist.setEmail(request.getParameter("email"));
        tourist.setMobileNumber(request.getParameter("mobile"));
        tourist.setCountry(request.getParameter("country"));
        tourist.setUsername(request.getParameter("username"));

        String password = request.getParameter("password");
        if (password != null && !password.trim().isEmpty()) {
            // Password exists, we’ll pass it separately to the DBUtil method
            request.setAttribute("password", password);
        }

        return tourist;
    }
}
