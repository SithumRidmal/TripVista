package com.tripvista.servlet;

import com.tripvista.modal.TourPackage;
import com.tripvista.service.TourPackageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/tour")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 20, maxRequestSize = 1024 * 1024 * 100)
public class TourPackageServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private TourPackageService packageService;

    @Override
    public void init() throws ServletException {
        packageService = new TourPackageService();
    }

    private String handleFileUpload(Part filePart, String uploadDir) throws IOException {
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uploadPath = getServletContext().getRealPath("") + File.separator + uploadDir;

            File dir = new File(uploadPath);
            if (!dir.exists()) dir.mkdirs();

            filePart.write(uploadPath + File.separator + fileName);
            return fileName;
        }
        return null;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    	HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect("admin/login"); // redirect to login if not logged in
            return;
        }
        
    	String action = request.getParameter("action");
    	
    	if (action == null) {
            List<TourPackage> tours = packageService.getAllTourPackages();
            request.setAttribute("tours", tours);
            request.getRequestDispatcher("/admin/admin-tours.jsp").forward(request, response);
        } else if ("view".equals(action)) {
            System.out.println("Servlet hit: loading tour list");
            List<TourPackage> tours = packageService.getAllTourPackages();
            // Debugging output
            System.out.println("Tours passed to JSP: " + tours.size());
            request.setAttribute("tours", tours);
            request.getRequestDispatcher("admin/admin-tours.jsp").forward(request, response);
        } else if (action.equals("edit")) {
            int id = Integer.parseInt(request.getParameter("id"));
            TourPackage tourPackage = packageService.getTourPackage(id);
            request.setAttribute("tourPackage", tourPackage);
            request.getRequestDispatcher("/admin/edit-package.jsp").forward(request, response);
        } else if (action.equals("delete")) {
            int id = Integer.parseInt(request.getParameter("id"));
            packageService.deleteTourPackage(id);
            response.sendRedirect("tour");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action.equals("create")) {
            String title = request.getParameter("title");
            String destination = request.getParameter("destination");
            String guide = request.getParameter("guide");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            String thumbnailFileName = null;  // Declare file name for the thumbnail
            
            List<String> imageFileNames = new ArrayList<>();  // List for multiple images
            // Loop through all parts of the request
            for (Part part : request.getParts()) {
                // Handle the main image (thumbnail)
                if (part.getName().equals("fileName")) {
                    thumbnailFileName = handleFileUpload(part, "tour/images");  // Save the main image
                } 
                // Handle additional images
                else if (part.getName().equals("images") && part.getSize() > 0) {
                    String fileName = handleFileUpload(part, "tour/images");  // Save the additional images
                    if (fileName != null) {
                        imageFileNames.add(fileName);  // Add file names to the list
                    }
                }
            }
            String mapEmbedUrl = request.getParameter("mapEmbedUrl");

            TourPackage tourPackage = new TourPackage();
            tourPackage.setTitle(title);
            tourPackage.setDestination(destination);
            tourPackage.setGuide(guide);
            tourPackage.setDescription(description);
            tourPackage.setPrice(price);
            tourPackage.setFileName(thumbnailFileName);
            tourPackage.setImages(imageFileNames);
            tourPackage.setMapEmbedUrl(mapEmbedUrl);

            if (packageService.createTourPackage(tourPackage, imageFileNames)) {
            	response.sendRedirect("tour");
            } else {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            }

        } else if (action.equals("update")) {
            int id = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String destination = request.getParameter("destination");
            String guide = request.getParameter("guide");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            String thumbnailFileName = null;

            List<String> newImages = new ArrayList<>();
            for (Part part : request.getParts()) {
                if (part.getName().equals("fileName")) {
                    thumbnailFileName = handleFileUpload(part, "tour/images");
                } else if (part.getName().equals("images") && part.getSize() > 0) {
                    String fileName = handleFileUpload(part, "tour/images");
                    if (fileName != null) newImages.add(fileName);
                }
            }
            String mapEmbedUrl = request.getParameter("mapEmbedUrl");

            TourPackage tourPackage = packageService.getTourPackage(id);
            tourPackage.setTitle(title);
            tourPackage.setDestination(destination);
            tourPackage.setGuide(guide);
            tourPackage.setDescription(description);
            tourPackage.setPrice(price);
            if (thumbnailFileName != null) tourPackage.setFileName(thumbnailFileName);

            if (!newImages.isEmpty()) {
                tourPackage.setImages(newImages); // Optionally handle appending or replacing
            }
            tourPackage.setMapEmbedUrl(mapEmbedUrl);

            if (packageService.updateTourPackage(tourPackage)) {
                response.sendRedirect("tour");
            } else {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            }
        }
    }
}
