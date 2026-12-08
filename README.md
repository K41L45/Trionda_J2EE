# Trionda — J2EE Ticketing Web Application

Trionda is a Java web application for managing football match ticket booking built with Jakarta Servlet, JSP, JDBC, and MySQL. The project was developed as a J2EE learning application and demonstrates common enterprise web architecture patterns such as DAO, Service, Facade, Factory, Strategy, Decorator, Observer, and Filter.

## Overview

Trionda provides two main user roles:

- **Customer**: view matches, view match details, book tickets, view booking history, and cancel bookings.
- **Admin**: monitor dashboard metrics, manage matches, view bookings, and close/open matches.

## Main Features

### Customer Features
- User registration and login
- Browse available matches
- View match details with ticket categories
- Confirm and submit ticket bookings
- See booking history
- Cancel an existing booking

### Admin Features
- Admin dashboard with revenue, customer, match, and booking summaries
- Manage match list
- Create new matches with ticket categories
- Open or close matches
- View all bookings

## Technology Stack

- **Java 17**
- **Jakarta Servlet 6.0**
- **JSP / JSTL**
- **Maven**
- **MySQL 8**
- **Tomcat 10.1+**

## Project Structure

- `src/main/java/com/trionda/servlet` — Controllers / servlet handlers
- `src/main/java/com/trionda/service` — Business logic services
- `src/main/java/com/trionda/dao` — Data access layer interfaces and implementations
- `src/main/java/com/trionda/model` — Domain entities
- `src/main/java/com/trionda/facade` — Booking facade for simplified access
- `src/main/java/com/trionda/factory` — Factory design patterns
- `src/main/java/com/trionda/strategy` — Pricing strategies
- `src/main/java/com/trionda/decorator` — Logging decorator for booking operations
- `src/main/java/com/trionda/observer` — Observers for audit and sold-out notifications
- `src/main/java/com/trionda/filter` — Authentication filter
- `src/main/webapp/WEB-INF/views` — JSP views for customer/admin pages

## Design Patterns Used

This project applies the following patterns to reflect J2EE best practices:

- **DAO Pattern** for database access abstraction
- **Service Layer** for business rules
- **Facade Pattern** to simplify booking flow through `BookingFacade`
- **Factory Pattern** for creating tickets and pricing strategies
- **Strategy Pattern** for regular and VIP pricing logic
- **Decorator Pattern** for logging booking service operations
- **Observer Pattern** for events such as audit logs and sold-out handling
- **Filter Pattern** for route-based authorization via `AuthFilter`

## Run locally on Windows

Trionda targets Java 17. The portfolio build was tested on Windows with JDK 21, the included Maven Wrapper (Maven 3.8.5), Apache Tomcat 10.1.52, and MariaDB 10.4.32. Run the following steps from the repository root.

### 1. Create the demo database

Open a MariaDB client using an account that can create a database. Choose a fresh database name for this demo. The example below uses `trionda_demo`.

```sql
CREATE DATABASE trionda_demo CHARACTER SET utf8mb4;
USE trionda_demo;
SOURCE database/schema.sql;
SOURCE database/seed.sql;
```

Start the client from the repository root so `SOURCE` can find both files. The seed creates two fictional fixtures, each with `REGULAR` and `VIP` ticket categories. Customer registration creates the first customer account. The seed contains no user accounts or booking records.

### 2. Build the WAR

Point `JAVA_HOME` to your JDK installation and run the wrapper in PowerShell:

```powershell
.\mvnw.cmd package
```

The output is `target/trionda.war`. For a deployable build, use a clean checkout and supply the database configuration to Tomcat at runtime. Maven can package a local `src/main/resources/db.properties` if one exists in the working directory.

### 3. Configure and start Tomcat

Provide all three environment variables to the Tomcat process:

| Variable | Value |
|---|---|
| `TRIONDA_DB_URL` | JDBC URL for your demo database, for example `jdbc:mysql://127.0.0.1:3306/trionda_demo` |
| `TRIONDA_DB_USERNAME` | Application database user with access to the demo schema |
| `TRIONDA_DB_PASSWORD` | Password for that database user |

Use the port of your own database instance. For local development, you can alternatively copy `src/main/resources/db.properties.example` to `src/main/resources/db.properties` and fill in your local values. The local configuration file is ignored by Git.

Copy `target/trionda.war` into the `webapps` directory of your Tomcat instance and start Tomcat with the environment above. With the default HTTP port, open `http://localhost:8080/trionda/register`, create a demo customer, and log in. The customer match list should show the two seeded fixtures.

New accounts use Argon2id password hashing. Accounts from the original course project that contain plaintext passwords require a reset or migration before they can authenticate with this version.

## Important URLs

- `/login` — Login page
- `/register` — Registration page
- `/customer/matches` — Customer match list
- `/customer/matches/detail` — Match detail page
- `/customer/bookings/confirm` — Booking confirmation page
- `/customer/bookings/history` — Booking history page
- `/admin/dashboard` — Admin dashboard
- `/admin/matches` — Admin match management
- `/admin/bookings` — Admin booking list

## Notes

- The app is designed for teaching purposes and demonstrates modular enterprise Java web development.
- Authentication is enforced through the `AuthFilter`, which restricts admin routes to users with the `ADMIN` role.
- The booking flow uses a facade to hide complexity from servlet controllers.

## Authors

Project developed as part of a J2EE course assignment.
