package com.library.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class BookAuthorDTO {
    private Long bookId;
    private String bookTitle;
    private String isbn;
    private String genre;
    private Integer publishedYear;
    private String language;
    private Long authorId;
    private String authorName;
    private String authorNationality;
}
