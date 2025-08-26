<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Biblioteca - Início</title>
    <style>
        body { font-family: system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, sans-serif; margin: 0; padding: 0; background: #f6f7fb; color: #222; }
        header { background: #4f46e5; color: #fff; padding: 24px; text-align: center; }
        main { max-width: 860px; margin: 24px auto; padding: 0 16px; }
        .card { background: #fff; border-radius: 12px; padding: 24px; box-shadow: 0 10px 20px rgba(0,0,0,0.06); }
        .actions { display: flex; gap: 12px; flex-wrap: wrap; }
        a.btn { display: inline-block; padding: 12px 18px; border-radius: 10px; text-decoration: none; color: #fff; background: #4f46e5; transition: transform .05s ease, box-shadow .2s; box-shadow: 0 6px 12px rgba(79,70,229,.3); }
        a.btn.secondary { background: #0ea5e9; box-shadow: 0 6px 12px rgba(14,165,233,.3); }
        a.btn:hover { transform: translateY(-1px); }
        p { line-height: 1.6; }
    </style>
</head>
<body>
<header>
    <h1>Biblioteca Escolar</h1>
    <p>Cadastre, liste e pesquise livros de forma simples</p>
</header>
<main>
    <div class="card">
        <p>Bem-vindo! Utilize as opções abaixo para começar:</p>
        <div class="actions">
            <a class="btn" href="cadastro.jsp">Cadastrar novo livro</a>
            <a class="btn secondary" href="lista.jsp">Ver lista de livros</a>
        </div>
    </div>
</main>
</body>
</html>