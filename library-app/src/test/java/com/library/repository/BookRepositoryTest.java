package com.library.repository;

import com.library.dto.BookAuthorDTO;
import com.library.entity.Author;
import com.library.entity.Book;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private AuthorRepository authorRepository;

    private Author author;

    @BeforeEach
    void setUp() {
        bookRepository.deleteAll();
        authorRepository.deleteAll();
        author = authorRepository.save(new Author("Agatha Christie", "British", "Queen of Crime", 1890));
        bookRepository.save(new Book("Murder on Orient Express", "ISBN-1", "Mystery", 1934, "English", author));
        bookRepository.save(new Book("And Then There Were None", "ISBN-2", "Mystery", 1939, "English", author));
    }

    @Test
    void testFindByGenre() {
        List<Book> mysteries = bookRepository.findByGenreIgnoreCase("mystery");
        assertThat(mysteries).hasSize(2);
    }

    @Test
    void testFindByAuthorId() {
        List<Book> books = bookRepository.findByAuthorId(author.getId());
        assertThat(books).hasSize(2);
    }

    @Test
    void testFindAllBooksWithAuthors_InnerJoin() {
        List<BookAuthorDTO> result = bookRepository.findAllBooksWithAuthors();
        assertThat(result).hasSize(2);
        assertThat(result.get(0).getAuthorName()).isEqualTo("Agatha Christie");
    }

    @Test
    void testSaveBook() {
        Book book = new Book("Death on the Nile", "ISBN-3", "Mystery", 1937, "English", author);
        Book saved = bookRepository.save(book);
        assertThat(saved.getId()).isNotNull();
        assertThat(saved.getTitle()).isEqualTo("Death on the Nile");
    }
}
