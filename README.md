# Vehicle Service Center Management System

A Java web application built with JSP, Servlet, and MySQL for managing vehicle service bookings, user profiles, and admin workflows.

## Features

- User registration and login
- Vehicle management (add, view, edit, delete)
- Service booking with status tracking
- Admin dashboard to manage users, vehicles, and bookings
- Service statistics panel for users

## Tech Stack

- Java
- JSP
- Servlet
- MySQL
- Apache Tomcat 9
- HTML/CSS/JavaScript

## Project Structure

- `src/` - Java source packages
- `WebContent/` - JSP pages, CSS, JS, images
- `database/vehicle_service.sql` - MySQL schema and seed data

## Setup

1. Create the database by running `database/vehicle_service.sql`.
2. Update `src/db/DBConnection.java` with your MySQL credentials.
3. Import the project into Eclipse as a Dynamic Web Project.
4. Build and deploy to Apache Tomcat 9.
   - Or use Maven: `mvn clean package`
5. Access the app at `http://localhost:8080/Vehicle_Service_Center_Management_System/`.

## Default admin credentials

- Email: `admin@example.com`
- Password: `admin123`
