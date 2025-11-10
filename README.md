# Online Gold Store

## Project Overview
The Online Gold Store is a web-based application that allows users to browse and purchase gold products. It features a user-friendly interface and an admin panel for managing products.

## Technologies Used
- **Frontend**: HTML, CSS, JavaScript
- **Backend**: JSP
- **Database**: MySQL
- **Server**: Apache Tomcat

## Project Structure
```
online-gold-store
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com
│   │   │       └── goldstore
│   │   │           ├── controller
│   │   │           │   └── HomeServlet.java
│   │   │           ├── model
│   │   │           │   └── Product.java
│   │   │           ├── dao
│   │   │           │   └── ProductDAO.java
│   │   │           └── util
│   │   │               └── DBConnection.java
│   │   ├── resources
│   │   │   └── db.properties
│   │   └── webapp
│   │       ├── index.jsp
│   │       ├── assets
│   │       │   ├── css
│   │       │   │   └── styles.css
│   │       │   └── js
│   │       │       └── main.js
│   │       └── WEB-INF
│   │           ├── web.xml
│   │           └── views
│   │               ├── product.jsp
│   │               └── admin.jsp
├── db
│   ├── schema.sql
│   └── seed-data.sql
├── pom.xml
├── .gitignore
└── README.md
```

## Setup Instructions
1. **Set up XAMPP**: Download and install XAMPP. Start the MySQL server from the XAMPP control panel.
2. **Import Database**: Open your MySQL client and import the `schema.sql` and `seed-data.sql` files located in the `db` directory to create the necessary tables and seed initial data.
3. **Install Apache Tomcat**: Download and install Apache Tomcat. Configure it to deploy web applications.
4. **Deploy Application**: Place the `online-gold-store` project folder in the `webapps` directory of your Tomcat installation.
5. **Run Application**: Start the Tomcat server and access the application via a web browser at `http://localhost:8080/online-gold-store`.

## Usage
- Users can browse through the list of gold products on the home page.
- Each product has a detailed view that includes an image, description, and price.
- Admins can manage products through the admin interface, allowing them to add, update, or delete products.

## License
This project is licensed under the MIT License.