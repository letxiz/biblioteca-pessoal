package com.projeto.backend.model;

public class Obra {
    private Long id;
    private String titulo;
    private String genero;
    private String autor;
    private  int nota;
    private boolean statusLeitura;

    public Obra(Long id, String titulo, String genero, String autor, int nota, boolean statusLeitura) {
        this.id = id;
        this.titulo = titulo;
        this.genero = genero;
        this.autor = autor;
        this.nota = nota;
        this.statusLeitura = statusLeitura;
    }
    public Long getId() {return id;}
    public String getTitulo() {return titulo;}
    public String getGenero() {return genero;}
    public String getAutor() {return autor;}
    public int getNota() {return nota;}
    public boolean isStatusLeitura() {return statusLeitura;}

}