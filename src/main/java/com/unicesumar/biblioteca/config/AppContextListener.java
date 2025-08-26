package com.unicesumar.biblioteca.config;

import com.unicesumar.biblioteca.model.Livro;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext context = sce.getServletContext();
        List<Livro> livros = Collections.synchronizedList(new ArrayList<>());
        context.setAttribute("livros", livros);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // nada a fazer no encerramento para este exemplo
    }
}