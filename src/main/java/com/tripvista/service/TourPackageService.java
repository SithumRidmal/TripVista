package com.tripvista.service;

import com.tripvista.modal.TourPackage;
import com.tripvista.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TourPackageService {

    public boolean createTourPackage(TourPackage tour, List<String> imageFileNames) {
    	String query = "INSERT INTO tour_package (title, destination, guide, price, description, file_name, map_embed_url) VALUES (?, ?, ?, ?, ?, ?, ?)";
        String imageQuery = "INSERT INTO tour_image (package_id, file_name) VALUES (?, ?)";

        try (Connection connection = DBConnection.getConnection()) {
            connection.setAutoCommit(false);

            try (PreparedStatement stmt = connection.prepareStatement(query, Statement.RETURN_GENERATED_KEYS)) {
                stmt.setString(1, tour.getTitle());
                stmt.setString(2, tour.getDestination());
                stmt.setString(3, tour.getGuide());
                stmt.setDouble(4, tour.getPrice());
                stmt.setString(5, tour.getDescription());
                stmt.setString(6, tour.getFileName());
                stmt.setString(7, tour.getMapEmbedUrl());

                int affectedRows = stmt.executeUpdate();
                if (affectedRows == 0) throw new SQLException("Creating tour package failed.");

                ResultSet generatedKeys = stmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    int tourId = generatedKeys.getInt(1);
                    tour.setId(tourId);

                    try (PreparedStatement imageStmt = connection.prepareStatement(imageQuery)) {
                        for (String fileName : imageFileNames) {
                            imageStmt.setInt(1, tourId);
                            imageStmt.setString(2, fileName);
                            imageStmt.addBatch();
                        }
                        imageStmt.executeBatch();
                    }
                }
            }

            connection.commit();
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public TourPackage getTourPackage(int id) {
        String query = "SELECT * FROM tour_package WHERE id = ?";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(query)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                TourPackage tour = mapResultSetToTour(rs);
                tour.setImages(getImagesForPackage(id));
                return tour;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<TourPackage> getAllTourPackages() {
        List<TourPackage> tours = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM tour_package";
            try (PreparedStatement stmt = conn.prepareStatement(sql);
                 ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    TourPackage tour = new TourPackage();
                    tour.setId(rs.getInt("id"));
                    tour.setTitle(rs.getString("title"));
                    tour.setDestination(rs.getString("destination"));
                    tour.setGuide(rs.getString("guide"));
                    tour.setDescription(rs.getString("description"));
                    tour.setPrice(rs.getDouble("price"));
                    tour.setFileName(rs.getString("file_name"));
                    tour.setMapEmbedUrl(rs.getString("map_embed_url"));

                    // Fetch images for this tour package
                    List<String> images = new ArrayList<>();
                    String imageSql = "SELECT file_name FROM tour_image WHERE package_id = ?";
                    try (PreparedStatement imageStmt = conn.prepareStatement(imageSql)) {
                        imageStmt.setInt(1, tour.getId());
                        try (ResultSet imageRs = imageStmt.executeQuery()) {
                            while (imageRs.next()) {
                                images.add(imageRs.getString("file_name"));
                            }
                        }
                    }
                    tour.setImages(images);
                    tours.add(tour);  // Add tour to list
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        // Print the size of the list to check if it's being populated correctly
        System.out.println("Total tours fetched: " + tours.size());
        
        return tours;
    }

    public List<String> getImagesForPackage(int packageId) {
        List<String> images = new ArrayList<>();
        String query = "SELECT file_name FROM tour_image WHERE package_id = ?";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(query)) {
            stmt.setInt(1, packageId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                images.add(rs.getString("file_name"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return images;
    }

    public boolean updateTourPackage(TourPackage tour) {
    	String query = "UPDATE tour_package SET title = ?, destination = ?, guide = ?, price = ?, description = ?, file_name = ?, map_embed_url = ? WHERE id = ?";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(query)) {
        	stmt.setString(1, tour.getTitle());
        	stmt.setString(2, tour.getDestination());
        	stmt.setString(3, tour.getGuide());
        	stmt.setDouble(4, tour.getPrice());
        	stmt.setString(5, tour.getDescription());
        	stmt.setString(6, tour.getFileName());
        	stmt.setString(7, tour.getMapEmbedUrl()); 
        	stmt.setInt(8, tour.getId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteTourPackage(int id) {
        String query = "DELETE FROM tour_package WHERE id = ?";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement stmt = connection.prepareStatement(query)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private TourPackage mapResultSetToTour(ResultSet rs) throws SQLException {
        TourPackage tour = new TourPackage();
        tour.setId(rs.getInt("id"));
        tour.setTitle(rs.getString("title"));
        tour.setDestination(rs.getString("destination"));
        tour.setGuide(rs.getString("guide"));
        tour.setPrice(rs.getDouble("price"));
        tour.setDescription(rs.getString("description"));
        tour.setFileName(rs.getString("file_name"));
        tour.setMapEmbedUrl(rs.getString("map_embed_url"));
        return tour;
    }
}
