package modelo;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.swing.table.DefaultTableModel;

public class Estudiante extends Persona {
    Conexion cn;
    private int id;
    private String carne;
    private int id_tipo_sangre;
    private String correo_electronico;

    public Estudiante() {}

    public Estudiante(String carne, int id, String nombres, String apellidos, String direccion, String telefono, String correo_electronico, int id_tipo_sangre, String fecha_nacimiento) {
        super(nombres, apellidos, direccion, telefono, fecha_nacimiento);
        this.carne = carne;
        this.id = id;
        this.id_tipo_sangre = id_tipo_sangre;
        this.correo_electronico = correo_electronico;
    }

    public String getCarne() {
        return carne;
    }

    public void setCarne(String carne) {
        this.carne = carne;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getId_tipo_sangre() {
        return id_tipo_sangre;
    }

    public void setId_tipo_sangre(int id_tipo_sangre) {
        this.id_tipo_sangre = id_tipo_sangre;
    }

    public String getCorreo_electronico() {
        return correo_electronico;
    }

    public void setCorreo_electronico(String correo_electronico) {
        this.correo_electronico = correo_electronico;
    }

    @Override
    public DefaultTableModel leer(){
        DefaultTableModel tabla = new DefaultTableModel();
        try{
            cn = new Conexion();
            cn.abrir_conexion();
            String query = "SELECT e.id_estudiante as id, e.carne, e.nombres, e.apellidos, e.direccion, e.telefono, e.correo_electronico, ts.sangre, e.fecha_nacimiento, e.id_tipo_sangre FROM estudiantes e INNER JOIN tipos_sangre ts ON e.id_tipo_sangre = ts.id_tipo_sangre;";
            ResultSet consulta = cn.conexionBD.createStatement().executeQuery(query);
            String encabezado[] = {"Id","Carné","Nombres","Apellidos","Dirección","Teléfono","Correo","Tipo Sangre","Nacimiento","Id_Tipo_Sangre"};
            tabla.setColumnIdentifiers(encabezado);
            String datos[] = new String[10];
            while(consulta.next()){
                datos[0] = consulta.getString("id");
                datos[1] = consulta.getString("carne");
                datos[2] = consulta.getString("nombres");
                datos[3] = consulta.getString("apellidos");
                datos[4] = consulta.getString("direccion");
                datos[5] = consulta.getString("telefono");
                datos[6] = consulta.getString("correo_electronico");
                datos[7] = consulta.getString("sangre");
                datos[8] = consulta.getString("fecha_nacimiento");
                datos[9] = consulta.getString("id_tipo_sangre");
                tabla.addRow(datos);
            }
            cn.cerrar_conexion();
        }catch(SQLException ex){
            System.out.println("Error: " + ex.getMessage());
        }
        return tabla;
    }

    @Override
    public int crear(){
        int retorno = 0;
        try{
            PreparedStatement parametro;
            cn = new Conexion();
            cn.abrir_conexion();
            String query = "INSERT INTO estudiantes(carne, nombres, apellidos, direccion, telefono, correo_electronico, id_tipo_sangre, fecha_nacimiento) VALUES(?,?,?,?,?,?,?,?)";
            parametro = cn.conexionBD.prepareStatement(query);
            parametro.setString(1, getCarne());
            parametro.setString(2, getNombres());
            parametro.setString(3, getApellidos());
            parametro.setString(4, getDireccion());
            parametro.setString(5, getTelefono());
            parametro.setString(6, getCorreo_electronico());
            parametro.setInt(7, getId_tipo_sangre());
            parametro.setString(8, getFecha_nacimiento());
            retorno = parametro.executeUpdate();
            cn.cerrar_conexion();
        }catch(SQLException ex){
            System.out.println("Error: " + ex.getMessage());
        }
        return retorno;
    }

    @Override
    public int actualizar(){
        int retorno = 0;
        try{
            PreparedStatement parametro;
            cn = new Conexion();
            cn.abrir_conexion();
            String query = "UPDATE estudiantes SET carne=?, nombres=?, apellidos=?, direccion=?, telefono=?, correo_electronico=?, id_tipo_sangre=?, fecha_nacimiento=? WHERE id_estudiante=?";
            parametro = cn.conexionBD.prepareStatement(query);
            parametro.setString(1, getCarne());
            parametro.setString(2, getNombres());
            parametro.setString(3, getApellidos());
            parametro.setString(4, getDireccion());
            parametro.setString(5, getTelefono());
            parametro.setString(6, getCorreo_electronico());
            parametro.setInt(7, getId_tipo_sangre());
            parametro.setString(8, getFecha_nacimiento());
            parametro.setInt(9, getId());
            retorno = parametro.executeUpdate();
            cn.cerrar_conexion();
        }catch(SQLException ex){
            System.out.println("Error: " + ex.getMessage());
        }
        return retorno;
    }

    @Override
    public int borrar(){
        int retorno = 0;
        try{
            PreparedStatement parametro;
            cn = new Conexion();
            cn.abrir_conexion();
            String query = "DELETE FROM estudiantes WHERE id_estudiante=?";
            parametro = cn.conexionBD.prepareStatement(query);
            parametro.setInt(1, getId());
            retorno = parametro.executeUpdate();
            cn.cerrar_conexion();
        }catch(SQLException ex){
            System.out.println("Error: " + ex.getMessage());
        }
        return retorno;
    }
}