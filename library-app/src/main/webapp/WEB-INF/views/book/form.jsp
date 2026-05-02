<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle} - Library</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f0f4f8; color: #333; }
        header { background: linear-gradient(135deg, #1a237e, #283593); color: white; padding: 18px 32px; display: flex; align-items: center; gap: 12px; }
        header h1 { font-size: 1.5rem; }
        nav { background: #283593; padding: 0 32px; display: flex; gap: 4px; }
        nav a { color: #c5cae9; text-decoration: none; padding: 12px 20px; display: inline-block; font-size: 0.9rem; transition: all 0.2s; border-bottom: 3px solid transparent; }
        nav a:hover, nav a.active { color: white; border-bottom-color: #ffab40; }
        .container { max-width: 580px; margin: 40px auto; padding: 0 24px; }
        .card { background: white; border-radius: 12px; padding: 36px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); }
        .card h2 { font-size: 1.4rem; color: #1a237e; margin-bottom: 28px; padding-bottom: 12px; border-bottom: 2px solid #e8eaf6; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-size: 0.88rem; font-weight: 600; color: #555; margin-bottom: 7px; }
        input[type="text"], input[type="number"], select {
            width: 100%; padding: 10px 14px; border: 1.5px solid #c5cae9; border-radius: 7px;
            font-size: 0.93rem; font-family: inherit; transition: border 0.2s; background: #fafbff;
        }
        input:focus, select:focus { outline: none; border-color: #3949ab; background: white; }
        .error { color: #c62828; font-size: 0.82rem; margin-top: 5px; }
        .alert { padding: 12px 18px; border-radius: 8px; margin-bottom: 20px; font-size: 0.92rem; }
        .alert-error { background: #ffebee; color: #c62828; border-left: 4px solid #ef5350; }
        .form-actions { display: flex; gap: 12px; margin-top: 28px; }
        .btn { display: inline-block; padding: 10px 26px; border-radius: 7px; font-size: 0.9rem; font-weight: 600; text-decoration: none; cursor: pointer; border: none; transition: all 0.2s; }
        .btn-primary { background: #1a237e; color: white; }
        .btn-primary:hover { background: #283593; }
        .btn-secondary { background: #e8eaf6; color: #1a237e; }
        .btn-secondary:hover { background: #c5cae9; }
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
    <div class="card">
        <h2>${pageTitle}</h2>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">${errorMessage}</div>
        </c:if>

        <c:choose>
            <c:when test="${editMode}">
                <form:form action="/books/update/${book.id}" method="post" modelAttribute="book">
            </c:when>
            <c:otherwise>
                <form:form action="/books/save" method="post" modelAttribute="book">
            </c:otherwise>
        </c:choose>

            <div class="form-group">
                <label for="title">Book Title *</label>
                <form:input path="title" id="title" placeholder="e.g. Pride and Prejudice"/>
                <form:errors path="title" cssClass="error"/>
            </div>
            <div class="form-group">
                <label for="isbn">ISBN</label>
                <form:input path="isbn" id="isbn" placeholder="e.g. 978-0141439518"/>
                <form:errors path="isbn" cssClass="error"/>
            </div>
            <div class="form-group">
                <label for="genre">Genre</label>
                <form:input path="genre" id="genre" placeholder="e.g. Romance, Dystopian"/>
                <form:errors path="genre" cssClass="error"/>
            </div>
            <div class="form-group">
                <label for="publishedYear">Published Year</label>
                <form:input path="publishedYear" id="publishedYear" type="number" placeholder="e.g. 1813"/>
                <form:errors path="publishedYear" cssClass="error"/>
            </div>
            <div class="form-group">
                <label for="language">Language</label>
                <form:input path="language" id="language" placeholder="e.g. English"/>
                <form:errors path="language" cssClass="error"/>
            </div>
            <div class="form-group">
                <label for="authorId">Author *</label>
                <select name="authorId" id="authorId" required>
                    <option value="">-- Select Author --</option>
                    <c:forEach var="author" items="${authors}">
                        <option value="${author.id}"
                            <c:if test="${author.id == selectedAuthorId}">selected</c:if>>
                            ${author.name}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    ${editMode ? 'Update Book' : 'Save Book'}
                </button>
                <a href="/books" class="btn btn-secondary">Cancel</a>
            </div>

        </form:form>
    </div>
</div>
</body>
</html>
