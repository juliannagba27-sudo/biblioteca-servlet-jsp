<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="br.com.biblioteca.model.Livro" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Biblioteca - Lista de Livros</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 980px; margin: 40px auto; }
        h1 { margin-bottom: 8px; }
        table { width: 100%; border-collapse: collapse; margin-top: 16px; }
        th, td { border: 1px solid #ddd; padding: 8px; }
        th { background: #f0f0f0; text-align: left; }
        .actions a, .actions button { padding: 8px 12px; border-radius: 6px; text-decoration: none; border: 0; }
        .primary { background: #2d6cdf; color: #fff; }
        .secondary { background: #555; color: #fff; }
        .search { background: #f7f7f7; padding: 12px; border-radius: 8px; }
        .empty { padding: 10px; background: #fff9e6; border: 1px solid #ffe2a8; border-radius: 6px;}
        input[type=text]{ width: 60%; padding: 8px; }
    </style>
</head>
<body>
    <h1>Livros cadastrados</h1>

    <div class="search">
        <form action="livro" method="get">
            <input type="hidden" name="action" value="buscar">
            <input type="text" name="q" placeholder="Buscar por título ou autor" value="<%= request.getAttribute("q") != null ? request.getAttribute("q") : "" %>">
            <button class="primary" type="submit">Buscar</button>
            <a class="secondary" href="livro?action=listar">Limpar</a>
            <a class="secondary" href="index.jsp">Cadastrar novo</a>
        </form>
    </div>

    <%
        List<Livro> livros = (List<Livro>) request.getAttribute("livros");
        if (livros != null && !livros.isEmpty()) {
    %>
        <table>
            <thead>
            <tr>
                <th>Título</th>
                <th>Autor</th>
                <th>Ano</th>
            </tr>
            </thead>
            <tbody>
            <%
                for (Livro l : livros) {
            %>
            <tr>
                <td><%= l.getTitulo() %></td>
                <td><%= l.getAutor() %></td>
                <td><%= l.getAnoPublicacao() %></td>
            </tr>
            <% } %>
            </tbody>
        </table>
    <%
        } else {
    %>
        <p class="empty">Nenhum livro encontrado.</p>
    <%
        }
    %>
</body>
</html>
