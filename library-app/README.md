# Library Management System — Spring Boot

A Spring Boot MVC application to manage **Authors** and **Books** with full CRUD operations, JSP views, and JUnit/Mockito unit tests.

## Tech Stack
- Java 17
- Spring Boot 3.2
- Spring Data JPA (H2 in-memory database)
- Spring MVC + JSP + JSTL
- Lombok
- JUnit 5 + Mockito

## Project Structure
```
src/main/java/com/library/
  entity/          — Author.java, Book.java
  repository/      — AuthorRepository.java, BookRepository.java
  service/         — AuthorService.java, BookService.java, DataSeeder.java
  controller/      — AuthorController.java, BookController.java, HomeController.java
  dto/             — BookAuthorDTO.java
src/main/webapp/WEB-INF/views/
  home.jsp
  author/list.jsp, author/form.jsp
  book/list.jsp, book/form.jsp
src/test/java/com/library/
  repository/      — AuthorRepositoryTest.java, BookRepositoryTest.java
  service/         — AuthorServiceTest.java, BookServiceTest.java
```

## Running the App
```bash
mvn spring-boot:run
```
Then open: http://localhost:8080

H2 Console: http://localhost:8080/h2-console  
(JDBC URL: `jdbc:h2:mem:librarydb`, user: `sa`, password: blank)

## Running Tests
```bash
mvn test
```

## Features
- **10 Authors + 10 Books** seeded automatically on startup
- **Create** Authors and Books via JSP forms with validation
- **Read** — list views with INNER JOIN query (BookAuthorDTO)
- **Update** — edit forms for both entities
- **Delete** — with integrity violation handling
- **Unit Tests** — Repository (@DataJpaTest) and Service (Mockito)
