package com.library.repository;

import com.library.dto.BookAuthorDTO;
import com.library.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    // Custom query: find books by genre
    List<Book> findByGenreIgnoreCase(String genre);

    // Custom query: find books by author id
    List<Book> findByAuthorId(Long authorId);

    // Custom JPQL INNER JOIN returning DTO projection
    @Query("""
            SELECT new com.library.dto.BookAuthorDTO(
                b.id, b.title, b.isbn, b.genre, b.publishedYear, b.language,
                a.id, a.name, a.nationality
            )
            FROM Book b INNER JOIN b.author a
            ORDER BY a.name, b.title
            """)
    List<BookAuthorDTO> findAllBooksWithAuthors();
}
