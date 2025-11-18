package com.biblioteca.system.conexiondb.Entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import java.util.List;

@Entity
@Table(name = "libro")
public class libro {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name = "titulo", columnDefinition = "TEXT", nullable = false)
    private String titulo;

    @Column(name = "cantidad", nullable = false)
    private int cantidad;

    @ManyToOne
    @JoinColumn(name = "id_autor", nullable = false)
    private autor autor;

    @ManyToOne
    @JoinColumn(name = "id_editorial", nullable = false)
    private editorial editorial;

    @Column(name = "anio_edicion", nullable = false)
    private int anioEdicion;

    @ManyToOne
    @JoinColumn(name = "id_genero", nullable = false)
    private id_genero genero;

    @Column(name = "num_pagina", nullable = false)
    private int numPagina;

    @Column(name = "descripcion", columnDefinition = "TEXT", nullable = false)
    private String descripcion;

    @Column(name = "imagen", length = 100, nullable = false)
    private String imagen;

    @Column(name = "estado", nullable = false)
    private int estado;

    @OneToMany(mappedBy = "libro", cascade = jakarta.persistence.CascadeType.ALL, orphanRemoval = true)
    private List<prestamos> prestamos;

    public libro() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public int getCantidad() {
        return cantidad;
    }

    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
    }

    public autor getAutor() {
        return autor;
    }

    public void setAutor(autor autor) {
        this.autor = autor;
    }

    public editorial getEditorial() {
        return editorial;
    }

    public void setEditorial(editorial editorial) {
        this.editorial = editorial;
    }

    public int getAnioEdicion() {
        return anioEdicion;
    }

    public void setAnioEdicion(int anioEdicion) {
        this.anioEdicion = anioEdicion;
    }

    public id_genero getGenero() {
        return genero;
    }

    public void setGenero(id_genero genero) {
        this.genero = genero;
    }

    public int getNumPagina() {
        return numPagina;
    }

    public void setNumPagina(int numPagina) {
        this.numPagina = numPagina;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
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

    public List<prestamos> getPrestamos() {
        return prestamos;
    }

    public void setPrestamos(List<prestamos> prestamos) {
        this.prestamos = prestamos;
    }
}