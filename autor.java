package com.biblioteca.system.conexiondb.Entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import java.util.List;

@Entity
@Table(name = "autor")
public class autor {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name = "autor", length = 150, nullable = false)
    private String autor;

    @Column(name = "imagen", length = 100, nullable = false)
    private String imagen;

    @Column(name = "estado", nullable = false)
    private int estado;

    @OneToMany(mappedBy = "autor", cascade = jakarta.persistence.CascadeType.ALL, orphanRemoval = true)
    private List<libro> libros;

    public autor() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getAutor() {
        return autor;
    }

    public void setAutor(String autor) {
        this.autor = autor;
    }

    public String getImagen() {
        return imagen;
    }

    public void setImagen(String imagen) {
        this.imagen = imagen;
    }

    public int getEstado() {
        return estado;
    }

    public void setEstado(int estado) {
        this.estado = estado;
    }

    public List<libro> getLibros() {
        return libros;
    }

    public void setLibros(List<libro> libros) {
        this.libros = libros;
    }

}

