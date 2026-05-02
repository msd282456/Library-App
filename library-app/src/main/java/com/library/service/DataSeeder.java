package com.library.service;

import com.library.entity.Author;
import com.library.entity.Book;
import com.library.repository.AuthorRepository;
import com.library.repository.BookRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
@RequiredArgsConstructor
public class DataSeeder implements CommandLineRunner {

    private final AuthorRepository authorRepository;
    private final BookRepository bookRepository;

    @Override
    public void run(String... args) {
        if (authorRepository.count() > 0) return;

        // Seed 10 Authors
        Author a1 = authorRepository.save(new Author("George Orwell", "British", "Eric Arthur Blair, known by his pen name George Orwell, was an English novelist and essayist.", 1903));
        Author a2 = authorRepository.save(new Author("J.K. Rowling", "British", "Author of the Harry Potter fantasy series.", 1965));
        Author a3 = authorRepository.save(new Author("Leo Tolstoy", "Russian", "One of the greatest authors of all time, known for War and Peace.", 1828));
        Author a4 = authorRepository.save(new Author("Agatha Christie", "British", "The Queen of Crime, author of 66 detective novels.", 1890));
        Author a5 = authorRepository.save(new Author("Mark Twain", "American", "Father of American literature, known for Tom Sawyer and Huckleberry Finn.", 1835));
        Author a6 = authorRepository.save(new Author("Jane Austen", "British", "Known for her witty social commentary and romantic fiction.", 1775));
        Author a7 = authorRepository.save(new Author("F. Scott Fitzgerald", "American", "Author of The Great Gatsby, a symbol of the Jazz Age.", 1896));
        Author a8 = authorRepository.save(new Author("Gabriel Garcia Marquez", "Colombian", "Pioneer of magical realism, Nobel Prize winner.", 1927));
        Author a9 = authorRepository.save(new Author("Haruki Murakami", "Japanese", "Contemporary Japanese novelist known for surrealist fiction.", 1949));
        Author a10 = authorRepository.save(new Author("Toni Morrison", "American", "Nobel Prize-winning author, known for Beloved.", 1931));

        // Seed 10 Books
        bookRepository.save(new Book("1984", "978-0451524935", "Dystopian", 1949, "English", a1));
        bookRepository.save(new Book("Harry Potter and the Sorcerer's Stone", "978-0439708180", "Fantasy", 1997, "English", a2));
        bookRepository.save(new Book("War and Peace", "978-1400079988", "Historical Fiction", 1869, "Russian", a3));
        bookRepository.save(new Book("Murder on the Orient Express", "978-0062693662", "Mystery", 1934, "English", a4));
        bookRepository.save(new Book("Adventures of Huckleberry Finn", "978-0486280615", "Adventure", 1884, "English", a5));
        bookRepository.save(new Book("Pride and Prejudice", "978-0141439518", "Romance", 1813, "English", a6));
        bookRepository.save(new Book("The Great Gatsby", "978-0743273565", "Literary Fiction", 1925, "English", a7));
        bookRepository.save(new Book("One Hundred Years of Solitude", "978-0060883287", "Magical Realism", 1967, "Spanish", a8));
        bookRepository.save(new Book("Norwegian Wood", "978-0375704024", "Literary Fiction", 1987, "Japanese", a9));
        bookRepository.save(new Book("Beloved", "978-1400033416", "Historical Fiction", 1987, "English", a10));
    }
}
