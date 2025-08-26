<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Lista de Livros</title>
    <style>
        body { font-family: system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, sans-serif; margin: 0; padding: 0; background: #f6f7fb; color: #222; }
        header { background: #4f46e5; color: #fff; padding: 16px; }
        main { max-width: 960px; margin: 24px auto; padding: 0 16px; }
        .card { background: #fff; border-radius: 12px; padding: 24px; box-shadow: 0 10px 20px rgba(0,0,0,0.06); }
        table { width: 100%; border-collapse: collapse; margin-top: 12px; }
        th, td { padding: 12px; border-bottom: 1px solid #e5e7eb; text-align: left; }
        th { background: #f3f4f6; }
        .toolbar { display: flex; gap: 12px; flex-wrap: wrap; align-items: center; }
        input[type="search"] { flex: 1; min-width: 220px; padding: 12px; border: 1px solid #e5e7eb; border-radius: 10px; }
        .btn { display: inline-block; padding: 10px 14px; border-radius: 10px; text-decoration: none; color: #fff; background: #4f46e5; }
        a { color: #4f46e5; text-decoration: none; }
        .empty { color: #6b7280; text-align: center; padding: 16px; }
    </style>
</head>
<body>
<header>
    <h2 style="margin:0">Livros Cadastrados</h2>
</header>
<main>
    <div class="card">
        <form class="toolbar" method="get" action="${pageContext.request.contextPath}/lista.jsp">
            <input type="search" name="busca" placeholder="Buscar por título ou autor" value="${param.busca}" />
            <button class="btn" type="submit">Buscar</button>
            <a class="btn" style="background:#0ea5e9" href="${pageContext.request.contextPath}/cadastro.jsp">Cadastrar novo</a>
        </form>

        <c:set var="busca" value="${fn:trim(param.busca)}" />
        <c:set var="livros" value="${applicationScope.livros}" />

        <table aria-label="Tabela de livros">
            <thead>
            <tr>
                <th>Título</th>
                <th>Autor</th>
                <th>Ano</th>
            </tr>
            </thead>
            <tbody>
            <c:set var="temResultados" value="false" />
            <c:forEach var="l" items="${livros}">
                <c:if test="${empty busca or fn:contains(fn:toLowerCase(l.titulo), fn:toLowerCase(busca)) or fn:contains(fn:toLowerCase(l.autor), fn:toLowerCase(busca))}">
                    <c:set var="temResultados" value="true" />
                    <tr>
                        <td>${l.titulo}</td>
                        <td>${l.autor}</td>
                        <td>${l.anoPublicacao}</td>
                    </tr>
                </c:if>
            </c:forEach>
            </tbody>
        </table>
        <c:if test="${not temResultados}">
            <div class="empty">
                <c:choose>
                    <c:when test="${empty livros}">Nenhum livro cadastrado até o momento.</c:when>
                    <c:otherwise>Nenhum resultado para "${busca}".</c:otherwise>
                </c:choose>
            </div>
        </c:if>
        <p style="margin-top:12px">
            <a href="${pageContext.request.contextPath}/">Início</a>
        </p>
    </div>
</main>
</body>
</html>