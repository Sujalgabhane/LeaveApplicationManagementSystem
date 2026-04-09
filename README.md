# Leave Application Management System

A Java web application built with Hibernate, Servlets, JSP, and MySQL for managing employee leave requests.

## Features

- User registration and login
- Leave application submission
- Leave history and status tracking
- Admin dashboard for managing users and leave requests
- Authentication filters for users and admins

## Prerequisites

- Java 17 or newer
- Apache Maven
- MySQL or compatible database
- Apache Tomcat

## Setup

1. Configure your database and update `src/main/resources/hibernate.cfg.xml`.
2. Build the project:

```bash
mvn clean package
```

3. Deploy the generated WAR to Tomcat or use the Maven Tomcat plugin.
4. Access the application in your browser at `http://localhost:8080/LeaveApplicationManagementSystem`.

## Project Structure

- `src/main/java` - Java source code
- `src/main/resources` - Hibernate configuration
- `src/main/webapp` - JSP views and static assets
- `pom.xml` - Maven build configuration

## Notes

- Ensure the database schema is available before starting the app.
- Update credentials in `hibernate.cfg.xml` for your environment.
