package com.unicesumar.biblioteca.servlet;

import com.unicesumar.biblioteca.model.Livro;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class LivroServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String titulo = req.getParameter("titulo");
        String autor = req.getParameter("autor");
        String anoStr = req.getParameter("anoPublicacao");

        int ano = 0;
        if (anoStr != null && !anoStr.trim().isEmpty()) {
            try {
                ano = Integer.parseInt(anoStr);
            } catch (NumberFormatException e) {
                ano = 0; // mantém 0 se não for um número válido
            }
        }

        Livro livro = new Livro(titulo, autor, ano);

        @SuppressWarnings("unchecked")
        List<Livro> livros = (List<Livro>) getServletContext().getAttribute("livros");
        if (livros != null) {
            livros.add(livro);
        }

        // Redireciona para a página de listagem (PRG - Post/Redirect/Get)
        resp.sendRedirect(req.getContextPath() + "/lista.jsp");
    }
}