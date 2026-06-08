# Enterprise Portal

A full-stack corporate website and content management system (CMS) built with Spring Boot and JSP. It provides a public-facing portal for company information, news, services, and recruitment, plus an admin console for content, media, users, and system configuration.

## Overview

| Item | Description |
|------|-------------|
| Type | Monolithic web application (public site + admin backend) |
| Language | Java 21 |
| Framework | Spring Boot 3.3.5, Spring MVC |
| Persistence | MyBatis 3.x (XML mappers) |
| Database | MySQL |
| View Layer | JSP + JSTL |
| Cache | EhCache (front-office data cache) |
| Build | Maven (WAR) |

The project was originally based on Spring 3.2 and external Tomcat deployment. It has been migrated to Spring Boot 3 with an embedded servlet container while keeping the existing JSP architecture and business logic.

## Features

### Public Portal

- Home page with hero carousel, service highlights, and company overview
- About Us, Services, News/Articles, Recruitment, Contact, and Online Message pages
- Responsive modern UI theme (`front-modern.css`)
- Site-wide settings driven by database (title, SEO, logo, contact info, site open/close)

### Admin Console (`/manage/**`)

- User authentication, roles, and profile management
- Article and category management
- Service, About, and Contact content management
- Homepage carousel image management
- Friend links, recruitment posts, and message inbox
- System settings (site metadata, ICP, favicon, image root path)
- Dynamic admin navigation menu
- System operation logs
- MySQL backup and restore utilities

### Technical Highlights

- Layered architecture: Controller → Service → DAO → MyBatis XML
- Generic `BaseController` for CRUD list/add/edit/delete flows
- `FrontCache` loads hot data at startup (settings, carousel, categories, etc.)
- Declarative transactions via Spring AOP on DAO layer
- File upload support (avatars, editor assets, carousel images)
- Captcha validation for public message submissions

## Project Structure

```
enterprise/
├── src/main/java/com/enterprise/
│   ├── EnterpriseApplication.java    # Spring Boot entry point
│   ├── config/                       # Startup initialization
│   ├── controller/
│   │   ├── front/                    # Public site controllers
│   │   └── manage/                   # Admin controllers
│   ├── service/                      # Business logic
│   ├── dao/                          # Data access
│   ├── entity/                       # Domain models
│   ├── cache/                        # EhCache providers & FrontCache
│   └── core/                         # SystemManage singleton
├── src/main/resources/
│   ├── application.yml
│   ├── conf.properties               # JDBC configuration
│   ├── config/module/                # MyBatis mapper XML files
│   └── spring/                       # Legacy Spring XML (transitional)
├── src/main/webapp/
│   ├── front/                        # Public JSP pages
│   ├── manage/                       # Admin JSP pages
│   ├── resource/                     # CSS, JS, images
│   └── attached/                     # Uploaded media files
└── enterprise.sql                    # Database schema & seed data
```

## Prerequisites

- JDK 21+
- Maven 3.9+ (or use the included `mvnw.cmd` wrapper on Windows)
- MySQL 5.7+ / 8.x

## Quick Start

### 1. Database setup

```sql
CREATE DATABASE enterprise DEFAULT CHARACTER SET utf8mb4;
```

Import the schema and seed data:

```bash
mysql -u root -p enterprise < enterprise.sql
```

### 2. Configure JDBC

Edit `src/main/resources/conf.properties`:

```properties
jdbc.url=jdbc:mysql://localhost:3306/enterprise?useUnicode=true&characterEncoding=utf8
jdbc.username=root
jdbc.password=your_password
```

### 3. Run the application

**Option A — Maven Wrapper (Windows)**

```bat
mvnw.cmd spring-boot:run
```

**Option B — IDE**

Run `com.enterprise.EnterpriseApplication` from IntelliJ IDEA.

**Option C — Package as WAR**

```bash
mvnw.cmd clean package
```

Deploy `target/enterprise.war` to an external Tomcat instance if required.

### 4. Access URLs

| Page | URL |
|------|-----|
| Public home | http://localhost:8080 |
| Admin login | http://localhost:8080/manage/user/login |

Default admin credentials are defined in `enterprise.sql` (check the `t_user` table after import).

## Configuration Notes

- **Image root path**: Configure `imageRootPath` in admin System Settings. For local Boot deployment, use `http://localhost:8080` or leave paths relative to the app context.
- **Static assets**: `/resource/**` and `/attached/**` are served via Spring MVC resource handlers.
- **Upload limit**: 1 MB per file (`application.yml` → `spring.servlet.multipart`).


