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
@Table(name = "editorial")
public class editorial {

      @Id
      @GeneratedValue(strategy = GenerationType.IDENTITY)
      private int id;

      @Column(name = "editorial", length = 150, nullable = false)
      private String editorial;

      @Column(name = "estado", nullable = false)
      private int estado;

      @OneToMany(mappedBy = "editorial", cascade = jakarta.persistence.CascadeType.ALL, orphanRemoval = true)
      private List<libro> libros;

      public editorial() {
      }

      public int getId() {
          return id;
      }

      public void setId(int id) {
          this.id = id;
      }

      public String getEditorial() {
          return editorial;
      }

      public void setEditorial(String editorial) {
          this.editorial = editorial;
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
