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
        input[type="text"], input[type="number"], textarea, select {
            width: 100%; padding: 10px 14px; border: 1.5px solid #c5cae9; border-radius: 7px;
            font-size: 0.93rem; font-family: inherit; transition: border 0.2s;
            background: #fafbff;
        }
        input:focus, textarea:focus, select:focus { outline: none; border-color: #3949ab; background: white; }
        textarea { resize: vertical; min-height: 90px; }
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
    <a href="/authors" class="active">Authors</a>
    <a href="/books">Books</a>
</nav>
<div class="container">
    <div class="card">
        <h2>${pageTitle}</h2>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">${errorMessage}</div>
        </c:if>

        <c:choose>
            <c:when test="${editMode}">
                <form:form action="/authors/update/${author.id}" method="post" modelAttribute="author">
            </c:when>
            <c:otherwise>
                <form:form action="/authors/save" method="post" modelAttribute="author">
            </c:otherwise>
        </c:choose>

            <div class="form-group">
                <label for="name">Full Name *</label>
                <form:input path="name" id="name" placeholder="e.g. Jane Austen"/>
                <form:errors path="name" cssClass="error"/>
            </div>
            <div class="form-group">
                <label for="nationality">Nationality *</label>
                <form:input path="nationality" id="nationality" placeholder="e.g. British"/>
                <form:errors path="nationality" cssClass="error"/>
            </div>
            <div class="form-group">
                <label for="birthYear">Birth Year</label>
                <form:input path="birthYear" id="birthYear" type="number" placeholder="e.g. 1775"/>
                <form:errors path="birthYear" cssClass="error"/>
            </div>
            <div class="form-group">
                <label for="bio">Biography</label>
                <form:textarea path="bio" id="bio" placeholder="Brief biography..."/>
                <form:errors path="bio" cssClass="error"/>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    ${editMode ? 'Update Author' : 'Save Author'}
                </button>
                <a href="/authors" class="btn btn-secondary">Cancel</a>
            </div>

        </form:form>
    </div>
</div>
</body>
</html>
