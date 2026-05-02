package com.library.repository;

import com.library.entity.Author;
import com.library.entity.Book;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
class AuthorRepositoryTest {

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private BookRepository bookRepository;

    private Author author1;
    private Author author2;

    @BeforeEach
    void setUp() {
        bookRepository.deleteAll();
        authorRepository.deleteAll();

        author1 = authorRepository.save(new Author("George Orwell", "British", "Novelist", 1903));
        author2 = authorRepository.save(new Author("Leo Tolstoy", "Russian", "Writer", 1828));
        // author2 has no books — should NOT appear in INNER JOIN result
        bookRepository.save(new Book("1984", "ISBN-001", "Dystopian", 1949, "English", author1));
    }

    @Test
    void testFindByNationality() {
        List<Author> british = authorRepository.findByNationality("British");
        assertThat(british).hasSize(1);
        assertThat(british.get(0).getName()).isEqualTo("George Orwell");
    }

    @Test
    void testFindByNameContainingIgnoreCase() {
        List<Author> result = authorRepository.findByNameContainingIgnoreCase("orwell");
        assertThat(result).hasSize(1);
    }

    @Test
    void testFindAuthorsWithBooks() {
        List<Author> result = authorRepository.findAuthorsWithBooks();
        // Only author1 has a book — INNER JOIN should return 1
        assertThat(result).hasSize(1);
        assertThat(result.get(0).getName()).isEqualTo("George Orwell");
    }

    @Test
    void testSaveAndFindById() {
        Author saved = authorRepository.save(new Author("Jane Austen", "British", "Novelist", 1775));
        assertThat(authorRepository.findById(saved.getId())).isPresent();
    }

    @Test
    void testCount() {
        assertThat(authorRepository.count()).isEqualTo(2);
    }
}
