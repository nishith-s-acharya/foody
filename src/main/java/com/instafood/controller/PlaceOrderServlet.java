package com.instafood.controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Timestamp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.instafood.daoimpl.OrderTableDAOImpl;
import com.instafood.daoimpl.OrderItemDAOImpl;
import com.instafood.model.OrderTable;
import com.instafood.model.OrderItem;
import com.instafood.model.User;

@WebServlet("/placeorder")
public class PlaceOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();

        // Verify user is logged in
        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            out.print("{\"success\":false,\"message\":\"Please login to place an order.\"}");
            out.flush();
            return;
        }

        // Read JSON body
        StringBuilder sb = new StringBuilder();
        BufferedReader reader = req.getReader();
        String line;
        while ((line = reader.readLine()) != null) {
            sb.append(line);
        }

        String jsonBody = sb.toString();

        try {
            // Simple JSON parsing without external libraries
            int restaurantId = extractIntValue(jsonBody, "restaurantId");
            double totalAmount = extractDoubleValue(jsonBody, "totalAmount");
            String paymentMethod = extractStringValue(jsonBody, "paymentMethod");

            // Create order
            OrderTable order = new OrderTable(
                    user.getUserId(),
                    new Timestamp(System.currentTimeMillis()),
                    totalAmount,
                    "Confirmed",
                    paymentMethod,
                    restaurantId
            );

            OrderTableDAOImpl orderDAO = new OrderTableDAOImpl();
            int orderId = orderDAO.addOrder(order);

            if (orderId > 0) {
                // Parse and insert order items
                OrderItemDAOImpl orderItemDAO = new OrderItemDAOImpl();
                String itemsJson = extractArrayValue(jsonBody, "items");

                if (itemsJson != null && !itemsJson.isEmpty()) {
                    // Split items array into individual objects
                    String[] itemObjects = splitJsonArray(itemsJson);

                    for (String itemJson : itemObjects) {
                        int menuId = extractIntValue(itemJson, "menuId");
                        int quantity = extractIntValue(itemJson, "quantity");
                        double price = extractDoubleValue(itemJson, "price");
                        double itemTotal = price * quantity;

                        OrderItem orderItem = new OrderItem(
                                orderId,
                                quantity,
                                itemTotal,
                                menuId
                        );

                        orderItemDAO.addOrderItem(orderItem);
                    }
                }

                out.print("{\"success\":true,\"orderId\":" + orderId + ",\"message\":\"Order placed successfully!\"}");
            } else {
                resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.print("{\"success\":false,\"message\":\"Failed to create order. Please try again.\"}");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"success\":false,\"message\":\"An error occurred while placing the order.\"}");
        }

        out.flush();
    }

    // ---- Simple JSON helper methods (no external library needed) ----

    private String extractStringValue(String json, String key) {
        String searchKey = "\"" + key + "\"";
        int keyIndex = json.indexOf(searchKey);
        if (keyIndex == -1) return "";

        int colonIndex = json.indexOf(":", keyIndex);
        if (colonIndex == -1) return "";

        int startQuote = json.indexOf("\"", colonIndex + 1);
        if (startQuote == -1) return "";

        int endQuote = json.indexOf("\"", startQuote + 1);
        if (endQuote == -1) return "";

        return json.substring(startQuote + 1, endQuote);
    }

    private int extractIntValue(String json, String key) {
        String searchKey = "\"" + key + "\"";
        int keyIndex = json.indexOf(searchKey);
        if (keyIndex == -1) return 0;

        int colonIndex = json.indexOf(":", keyIndex);
        if (colonIndex == -1) return 0;

        StringBuilder numStr = new StringBuilder();
        for (int i = colonIndex + 1; i < json.length(); i++) {
            char c = json.charAt(i);
            if (c == ' ' || c == '\t' || c == '\n' || c == '\r') continue;
            if (Character.isDigit(c) || c == '-') {
                numStr.append(c);
            } else if (numStr.length() > 0) {
                break;
            }
        }

        try {
            return Integer.parseInt(numStr.toString());
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    private double extractDoubleValue(String json, String key) {
        String searchKey = "\"" + key + "\"";
        int keyIndex = json.indexOf(searchKey);
        if (keyIndex == -1) return 0.0;

        int colonIndex = json.indexOf(":", keyIndex);
        if (colonIndex == -1) return 0.0;

        StringBuilder numStr = new StringBuilder();
        for (int i = colonIndex + 1; i < json.length(); i++) {
            char c = json.charAt(i);
            if (c == ' ' || c == '\t' || c == '\n' || c == '\r') continue;
            if (Character.isDigit(c) || c == '.' || c == '-') {
                numStr.append(c);
            } else if (numStr.length() > 0) {
                break;
            }
        }

        try {
            return Double.parseDouble(numStr.toString());
        } catch (NumberFormatException e) {
            return 0.0;
        }
    }

    private String extractArrayValue(String json, String key) {
        String searchKey = "\"" + key + "\"";
        int keyIndex = json.indexOf(searchKey);
        if (keyIndex == -1) return "";

        int bracketStart = json.indexOf("[", keyIndex);
        if (bracketStart == -1) return "";

        int depth = 0;
        for (int i = bracketStart; i < json.length(); i++) {
            if (json.charAt(i) == '[') depth++;
            if (json.charAt(i) == ']') depth--;
            if (depth == 0) {
                return json.substring(bracketStart + 1, i);
            }
        }
        return "";
    }

    private String[] splitJsonArray(String arrayContent) {
        java.util.List<String> items = new java.util.ArrayList<>();
        int depth = 0;
        int start = -1;

        for (int i = 0; i < arrayContent.length(); i++) {
            char c = arrayContent.charAt(i);
            if (c == '{') {
                if (depth == 0) start = i;
                depth++;
            } else if (c == '}') {
                depth--;
                if (depth == 0 && start >= 0) {
                    items.add(arrayContent.substring(start, i + 1));
                    start = -1;
                }
            }
        }

        return items.toArray(new String[0]);
    }
}
