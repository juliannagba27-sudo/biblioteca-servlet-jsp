<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Biblioteca - Cadastro de Livros</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 840px; margin: 40px auto; }
        h1 { margin-bottom: 8px; }
        form { background: #f7f7f7; padding: 16px; border-radius: 8px; }
        label { display:block; margin-top: 8px; }
        input[type=text], input[type=number] { width: 100%; padding: 8px; box-sizing: border-box; }
        button, input[type=submit] { padding: 10px 16px; border: 0; background: #2d6cdf; color: white; border-radius: 6px; cursor: pointer; }
        a.button { text-decoration: none; display: inline-block; margin-left: 8px; background: #555; color: #fff; padding: 10px 12px; border-radius: 6px; }
        .tip { color:#333; font-size: 0.95em; }
    </style>
</head>
<body>
    <h1>Cadastro de Livros</h1>
    <p class="tip">Preencha os campos abaixo e clique em <b>Cadastrar</b>.</p>
    <form action="livro" method="post" accept-charset="UTF-8">
        <label for="titulo">Título</label>
        <input id="titulo" name="titulo" type="text" required>

        <label for="autor">Autor</label>
        <input id="autor" name="autor" type="text" required>

        <label for="ano">Ano de publicação</label>
        <input id="ano" name="anoPublicacao" type="number" min="0" step="1" required>

        <div style="margin-top:12px;">
            <input type="submit" value="Cadastrar">
            <a class="button" href="livro?action=listar">Ver livros cadastrados</a>
        </div>
    </form>
</body>
</html>
