package modelo;

import javax.swing.table.DefaultTableModel;

/**
 * Clase abstracta Persona que define atributos comunes y métodos básicos.
 */
public abstract class Persona {
    private String nombres;
    private String apellidos;
    private String direccion;
    private String telefono;
    private String fecha_nacimiento;

    public Persona() {
    }

    public Persona(String nombres, String apellidos, String direccion, String telefono, String fecha_nacimiento) {
        this.nombres = nombres;
        this.apellidos = apellidos;
        this.direccion = direccion;
        this.telefono = telefono;
        this.fecha_nacimiento = fecha_nacimiento;
    }

    // Getters y setters
    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getFecha_nacimiento() {
        return fecha_nacimiento;
    }

    public void setFecha_nacimiento(String fecha_nacimiento) {
        this.fecha_nacimiento = fecha_nacimiento;
    }

    // Métodos abstractos para CRUD que deben implementar las subclases
    public abstract int crear();
    public abstract DefaultTableModel leer();
    public abstract int actualizar();
    public abstract int borrar();
}