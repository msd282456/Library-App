package com.library.repository;

import com.library.entity.Author;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface AuthorRepository extends JpaRepository<Author, Long> {

    // Custom query: find authors by nationality
    List<Author> findByNationality(String nationality);

    // Custom query: find authors whose name contains keyword (case-insensitive)
    List<Author> findByNameContainingIgnoreCase(String name);

    // JPQL inner join – return authors who have at least one book
    @Query("SELECT DISTINCT a FROM Author a INNER JOIN a.books b")
    List<Author> findAuthorsWithBooks();
}
