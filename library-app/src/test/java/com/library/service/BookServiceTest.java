package com.library.service;

import com.library.dto.BookAuthorDTO;
import com.library.entity.Author;
import com.library.entity.Book;
import com.library.repository.BookRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @Mock
    private AuthorService authorService;

    @InjectMocks
    private BookService bookService;

    private Author author;
    private Book book;

    @BeforeEach
    void setUp() {
        author = new Author(1L, "J.K. Rowling", "British", "Harry Potter author", 1965, null);
        book = new Book(1L, "Harry Potter", "ISBN-HP1", "Fantasy", 1997, "English", author);
    }

    @Test
    void testGetAllBooks() {
        when(bookRepository.findAll()).thenReturn(Arrays.asList(book));
        List<Book> result = bookService.getAllBooks();
        assertThat(result).hasSize(1);
    }

    @Test
    void testGetBookById_Found() {
        when(bookRepository.findById(1L)).thenReturn(Optional.of(book));
        Book result = bookService.getBookById(1L);
        assertThat(result.getTitle()).isEqualTo("Harry Potter");
    }

    @Test
    void testGetBookById_NotFound() {
        when(bookRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(RuntimeException.class, () -> bookService.getBookById(99L));
    }

    @Test
    void testSaveBook() {
        when(authorService.getAuthorById(1L)).thenReturn(author);
        when(bookRepository.save(any(Book.class))).thenReturn(book);
        Book saved = bookService.saveBook(new Book(), 1L);
        assertThat(saved).isNotNull();
        verify(bookRepository, times(1)).save(any(Book.class));
    }

    @Test
    void testUpdateBook() {
        Book updatedBook = new Book(null, "Harry Potter 2", "ISBN-HP2", "Fantasy", 1998, "English", null);
        when(bookRepository.findById(1L)).thenReturn(Optional.of(book));
        when(authorService.getAuthorById(1L)).thenReturn(author);
        when(bookRepository.save(any(Book.class))).thenReturn(book);
        Book result = bookService.updateBook(1L, updatedBook, 1L);
        assertThat(result).isNotNull();
        verify(bookRepository, times(1)).save(any(Book.class));
    }

    @Test
    void testGetAllBooksWithAuthors() {
        BookAuthorDTO dto = new BookAuthorDTO(1L, "Harry Potter", "ISBN-HP1", "Fantasy",
                1997, "English", 1L, "J.K. Rowling", "British");
        when(bookRepository.findAllBooksWithAuthors()).thenReturn(Arrays.asList(dto));
        List<BookAuthorDTO> result = bookService.getAllBooksWithAuthors();
        assertThat(result).hasSize(1);
        assertThat(result.get(0).getAuthorName()).isEqualTo("J.K. Rowling");
    }

    @Test
    void testDeleteBook() {
        doNothing().when(bookRepository).deleteById(1L);
        bookService.deleteBook(1L);
        verify(bookRepository, times(1)).deleteById(1L);
    }
}
