<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Books - Library</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f0f4f8; color: #333; }
        header { background: linear-gradient(135deg, #1a237e, #283593); color: white; padding: 18px 32px; display: flex; align-items: center; gap: 12px; }
        header h1 { font-size: 1.5rem; }
        nav { background: #283593; padding: 0 32px; display: flex; gap: 4px; }
        nav a { color: #c5cae9; text-decoration: none; padding: 12px 20px; display: inline-block; font-size: 0.9rem; transition: all 0.2s; border-bottom: 3px solid transparent; }
        nav a:hover, nav a.active { color: white; border-bottom-color: #ffab40; }
        .container { max-width: 1200px; margin: 32px auto; padding: 0 24px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; }
        .page-header h2 { font-size: 1.6rem; color: #1a237e; }
        .btn { display: inline-block; padding: 9px 20px; border-radius: 6px; text-decoration: none; font-size: 0.88rem; font-weight: 600; cursor: pointer; border: none; transition: all 0.2s; }
        .btn-primary { background: #1a237e; color: white; }
        .btn-primary:hover { background: #283593; }
        .btn-warning { background: #f57c00; color: white; }
        .btn-warning:hover { background: #e65100; }
        .btn-danger { background: #c62828; color: white; }
        .btn-danger:hover { background: #b71c1c; }
        .alert { padding: 12px 20px; border-radius: 8px; margin-bottom: 20px; font-size: 0.92rem; }
        .alert-success { background: #e8f5e9; color: #2e7d32; border-left: 4px solid #4caf50; }
        .alert-error { background: #ffebee; color: #c62828; border-left: 4px solid #ef5350; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 12px; overflow: hidden; box-shadow: 0 2px 12px rgba(0,0,0,0.07); }
        thead { background: #1a237e; color: white; }
        th { padding: 14px 16px; text-align: left; font-size: 0.88rem; font-weight: 600; }
        td { padding: 13px 16px; font-size: 0.9rem; border-bottom: 1px solid #e8eaf6; }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #f5f6ff; }
        .actions { display: flex; gap: 8px; }
        .badge { display: inline-block; padding: 3px 10px; border-radius: 20px; font-size: 0.78rem; font-weight: 600; }
        .badge-green { background: #e8f5e9; color: #2e7d32; }
        .badge-purple { background: #f3e5f5; color: #7b1fa2; }
        .note { font-size: 0.8rem; color: #888; margin-top: 6px; padding: 6px 12px; background: #e8eaf6; border-radius: 6px; display: inline-block; }
    </style>
</head>
<body>
<header>
    <span style="font-size:1.8rem">📚</span>
    <h1>Library Management System</h1>
</header>
<nav>
    <a href="/">Home</a>
    <a href="/authors">Authors</a>
    <a href="/books" class="active">Books</a>
</nav>
<div class="container">
    <div class="page-header">
        <h2>📖 Books</h2>
        <a href="/books/new" class="btn btn-primary">+ Add Book</a>
    </div>

    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">${successMessage}</div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">${errorMessage}</div>
    </c:if>

    <div class="note">Results from INNER JOIN between Books and Authors tables</div>
    <br/>

    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Title</th>
                <th>Author</th>
                <th>Nationality</th>
                <th>Genre</th>
                <th>Year</th>
                <th>Language</th>
                <th>ISBN</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${booksWithAuthors}" varStatus="status">
                <tr>
                    <td>${status.count}</td>
                    <td><strong>${item.bookTitle}</strong></td>
                    <td>${item.authorName}</td>
                    <td><span class="badge badge-blue">${item.authorNationality}</span></td>
                    <td><span class="badge badge-green">${item.genre}</span></td>
                    <td>${item.publishedYear}</td>
                    <td><span class="badge badge-purple">${item.language}</span></td>
                    <td style="font-size:0.8rem;color:#888">${item.isbn}</td>
                    <td>
                        <div class="actions">
                            <a href="/books/edit/${item.bookId}" class="btn btn-warning">Edit</a>
                            <a href="/books/delete/${item.bookId}" class="btn btn-danger"
                               onclick="return confirm('Delete this book?')">Delete</a>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty booksWithAuthors}">
                <tr><td colspan="9" style="text-align:center;padding:32px;color:#999">No books found.</td></tr>
            </c:if>
        </tbody>
    </table>
</div>
</body>
</html>
