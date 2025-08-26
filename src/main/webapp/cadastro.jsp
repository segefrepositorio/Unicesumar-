<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Cadastrar Livro</title>
    <style>
        body { font-family: system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, sans-serif; margin: 0; padding: 0; background: #f6f7fb; color: #222; }
        header { background: #4f46e5; color: #fff; padding: 16px; }
        main { max-width: 760px; margin: 24px auto; padding: 0 16px; }
        .card { background: #fff; border-radius: 12px; padding: 24px; box-shadow: 0 10px 20px rgba(0,0,0,0.06); }
        label { display: block; font-weight: 600; margin-top: 12px; }
        input { width: 100%; padding: 12px; border: 1px solid #e5e7eb; border-radius: 10px; margin-top: 6px; box-sizing: border-box; }
        button { margin-top: 16px; padding: 12px 18px; border: 0; border-radius: 10px; background: #4f46e5; color: #fff; cursor: pointer; box-shadow: 0 6px 12px rgba(79,70,229,.3); }
        a { color: #4f46e5; text-decoration: none; }
    </style>
</head>
<body>
<header>
    <h2 style="margin:0">Cadastrar Livro</h2>
</header>
<main>
    <div class="card">
        <form action="${pageContext.request.contextPath}/livros" method="post" accept-charset="UTF-8">
            <label for="titulo">Título</label>
            <input type="text" id="titulo" name="titulo" required placeholder="Ex.: Dom Casmurro" />

            <label for="autor">Autor</label>
            <input type="text" id="autor" name="autor" required placeholder="Ex.: Machado de Assis" />

            <label for="anoPublicacao">Ano de publicação</label>
            <input type="number" id="anoPublicacao" name="anoPublicacao" min="0" max="2100" placeholder="Ex.: 1899" />

            <button type="submit">Cadastrar</button>
        </form>
        <p style="margin-top:12px">
            <a href="${pageContext.request.contextPath}/lista.jsp">Ver lista de livros</a>
            ·
            <a href="${pageContext.request.contextPath}/">Início</a>
        </p>
    </div>
</main>
</body>
</html>