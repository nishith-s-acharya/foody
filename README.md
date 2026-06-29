# Instafood (Tapify Food) 🍔

A premium, dark-themed Java EE web application for street-food curation, ordering, and delivery. 

Designed under the brand name **Tapify Food**, this application connects users to curated local food vendors, offering a modern, visually stunning user experience paired with a robust, enterprise-grade Java backend architecture.

---

## 🌟 Key Features

* **Premium Dark-Themed UI:** A fully responsive, modern web interface utilizing Google Fonts (*Outfit* for headings, *Inter* for body), custom CSS variables, glassmorphism, hover micro-animations, and Font Awesome icons.
* **Dynamic Catalog Curation:** Users can browse active local food vendors (such as biryani houses, dessert parlors, pizza boutiques, etc.) and view their detailed menu items, complete with descriptions, ratings, and availability status.
* **Interactive Shopping Cart:** Real-time client-side cart management leveraging `localStorage` (`tapify_cart`) to handle adding, updating, and removing items instantly.
* **Secure Authentication & Roles:** Clean user signup and login forms with secure password hashing powered by **jBCrypt**. Supports role-based actions (e.g., customer, admin).
* **Order Processing & History:** End-to-end checkout system that persists order details and displays purchase history with item breakdowns.
* **Rigorous MVC & DAO Architecture:** Adheres strictly to the Model-View-Controller (MVC) design pattern and the Data Access Object (DAO) pattern to separate business logic, database queries, and representation.

---

## 🛠️ Technology Stack

| Component | Technology / Library |
| :--- | :--- |
| **Backend Language** | Java SE 21 |
| **Web Framework** | Jakarta EE 10 / Servlet 6.0 |
| **Servlet Container** | Apache Tomcat 10.1+ |
| **Database** | MySQL 8.x (DB: `foody`) |
| **JDBC Driver** | `mysql-connector-j-9.2.0` |
| **Security** | jBCrypt (Password Hashing) |
| **Frontend** | HTML5, CSS3, JSP (JavaServer Pages), Vanilla JS |
| **Icons & Fonts** | Font Awesome 6.4, Google Fonts (*Outfit*, *Inter*) |
| **IDE Support** | Eclipse Dynamic Web Project |

---

## 📁 Repository Directory Structure

```text
Instafood/
├── .settings/                # Eclipse project settings
├── build/                    # Compiled classes and build artifacts
├── src/
│   └── main/
│       ├── java/
│       │   └── com/instafood/
│       │       ├── controller/   # Jakarta Servlets (Login, Register, Menu, Order, etc.)
│       │       ├── dao/          # DAO Interfaces defining DB CRUD signatures
│       │       ├── daoimpl/      # JDBC-based DAO implementations
│       │       ├── model/        # Plain Old Java Objects (POJOs) matching DB entities
│       │       ├── test/         # DB seeders and utility tests (PopulateDB, Test)
│       │       └── util/         # Database helper classes (DBConnection)
│       │   └── org/mindrot/      # jBCrypt library implementation
│       └── webapp/
│           ├── META-INF/         # App manifest
│           ├── WEB-INF/
│           │   ├── lib/          # Package dependencies (mysql-connector JAR)
│           │   └── web.xml       # Web deployment descriptor
│           ├── home.html         # Application landing page
│           ├── login.html        # User login portal
│           ├── register.html     # User registration portal
│           ├── cart.html         # Client-side shopping cart
│           ├── restaurant.jsp    # Dynamic JSP page showing all active restaurants
│           ├── menu.jsp          # Dynamic JSP page showing menu items for a restaurant
│           └── orderhistory.jsp  # Dynamic JSP page showing user's past orders
├── .classpath                # Eclipse classpath configuration
└── .project                  # Eclipse project descriptor
```

---

## 🗄️ Database Schema

The system uses a relational MySQL database named `foody`. The schema contains the following tables:

1. **`user`**: Stores details of registered users.
2. **`restaurant`**: Curation of available food hubs (rating, delivery time, image paths).
3. **`menu`**: Food items linked to restaurants (price, description, availability).
4. **`ordertable`**: Root order details (total amount, payment method, user mapping).
5. **`orderitem`**: Line-items inside an order containing quantities and total prices.

---

## 🚀 Setup and Installation

### 1. Prerequisites
* **JDK 21** installed and configured in your environment.
* **Apache Tomcat 10.1+** installed.
* **MySQL Server** installed and running on port `3306`.
* **Eclipse IDE** (Eclipse IDE for Enterprise Java and Web Developers recommended).

### 2. Database Configuration & Seeding
1. Open MySQL and check that it is running.
2. Review the database credentials in [DBConnection.java](src/main/java/com/instafood/util/DBConnection.java):
   ```java
   private static String url = "jdbc:mysql://localhost:3306/foody?createDatabaseIfNotExist=true";
   private static String username = "root"; // Update if your username is different
   private static String password = "";     // Update if your password is different
   ```
3. Run the seeder class [PopulateDB.java](src/main/java/com/instafood/test/PopulateDB.java) as a standard Java Application. This script will:
   * Create the `foody` database if it doesn't exist.
   * Drop any existing tables to avoid duplicate entries.
   * Build all five tables with proper primary keys, foreign key constraints, and cascade actions.
   * Populate 8 realistic premium restaurants and their corresponding menus with image URLs from Unsplash.

### 3. Importing & Deploying in Eclipse
1. Import the folder into Eclipse: **File > Import... > General > Existing Projects into Workspace**.
2. Target the runtime: Right-click project > **Properties > Targeted Runtimes**, and select **Apache Tomcat v10.1**.
3. Run the application: Right-click the project > **Run As > Run on Server**.
4. Access the web app at `http://localhost:8080/Instafood/` (or your local servlet path mapping).
