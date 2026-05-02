<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Library Management System</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f0f4f8; color: #333; }
        header { background: linear-gradient(135deg, #1a237e, #283593); color: white; padding: 18px 32px; display: flex; align-items: center; gap: 12px; }
        header h1 { font-size: 1.5rem; font-weight: 700; letter-spacing: 0.5px; }
        nav { background: #283593; padding: 0 32px; display: flex; gap: 4px; }
        nav a { color: #c5cae9; text-decoration: none; padding: 12px 20px; display: inline-block; font-size: 0.9rem; transition: all 0.2s; border-bottom: 3px solid transparent; }
        nav a:hover, nav a.active { color: white; border-bottom-color: #ffab40; }
        .hero { background: linear-gradient(135deg, #1a237e 0%, #3949ab 100%); color: white; text-align: center; padding: 72px 32px; }
        .hero h2 { font-size: 2.4rem; margin-bottom: 12px; }
        .hero p { font-size: 1.1rem; opacity: 0.85; margin-bottom: 36px; }
        .cards { display: flex; gap: 24px; justify-content: center; flex-wrap: wrap; padding: 48px 32px; }
        .card { background: white; border-radius: 12px; padding: 32px 28px; width: 280px; text-align: center; box-shadow: 0 4px 20px rgba(0,0,0,0.08); transition: transform 0.2s, box-shadow 0.2s; }
        .card:hover { transform: translateY(-4px); box-shadow: 0 8px 30px rgba(0,0,0,0.14); }
        .card .icon { font-size: 3rem; margin-bottom: 16px; }
        .card h3 { font-size: 1.3rem; margin-bottom: 10px; color: #1a237e; }
        .card p { color: #666; font-size: 0.9rem; margin-bottom: 20px; line-height: 1.5; }
        .btn { display: inline-block; padding: 10px 24px; border-radius: 6px; text-decoration: none; font-size: 0.9rem; font-weight: 600; transition: all 0.2s; }
        .btn-primary { background: #1a237e; color: white; }
        .btn-primary:hover { background: #283593; }
        .btn-secondary { background: #e8eaf6; color: #1a237e; }
        .btn-secondary:hover { background: #c5cae9; }
        footer { text-align: center; padding: 20px; background: #283593; color: #c5cae9; font-size: 0.85rem; margin-top: 40px; }
    </style>
</head>
<body>
<header>
    <span style="font-size:1.8rem">📚</span>
    <h1>Library Management System</h1>
</header>
<nav>
    <a href="/" class="active">Home</a>
    <a href="/authors">Authors</a>
    <a href="/books">Books</a>
</nav>
<div class="hero">
    <h2>Welcome to the Library</h2>
    <p>Manage your collection of books and authors with ease.</p>
    <a href="/books" class="btn btn-primary" style="margin-right:12px">Browse Books</a>
    <a href="/authors" class="btn" style="background:rgba(255,255,255,0.15);color:white">View Authors</a>
</div>
<div class="cards">
    <div class="card">
        <div class="icon">✍️</div>
        <h3>Authors</h3>
        <p>Manage author profiles including nationality, biography, and birth year.</p>
        <a href="/authors" class="btn btn-secondary">View All</a>
        <a href="/authors/new" class="btn btn-primary" style="margin-left:8px">Add New</a>
    </div>
    <div class="card">
        <div class="icon">📖</div>
        <h3>Books</h3>
        <p>Manage your book catalog with genre, ISBN, publication year, and language.</p>
        <a href="/books" class="btn btn-secondary">View All</a>
        <a href="/books/new" class="btn btn-primary" style="margin-left:8px">Add New</a>
    </div>
</div>
<footer>
    &copy; 2024 Library Management System &mdash; Built with Spring Boot &amp; JSP
</footer>
</body>
</html>
