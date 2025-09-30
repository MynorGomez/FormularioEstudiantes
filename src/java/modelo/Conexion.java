package modelo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Clase para manejar conexión a MySQL
 */
public class Conexion {
    public Connection conexionBD;
    private final String puerto = "3306";
    private final String bd = "universidad";
    private final String urlConexion = String.format("jdbc:mysql://localhost:%s/%s?useSSL=false&serverTimezone=UTC", puerto, bd);
    private final String usuario = "root";
    private final String contra = "Minato15@";
    private final String jdbc = "com.mysql.cj.jdbc.Driver";
    
    public void abrir_conexion() {
        try {
            Class.forName(jdbc);
            conexionBD = DriverManager.getConnection(urlConexion, usuario, contra);
            System.out.println("Conexión Exitosa...");
        } catch (ClassNotFoundException | SQLException ex) {
            System.err.println("Error al abrir conexión: " + ex.getMessage());
            ex.printStackTrace();
        }
    }
    
    public void cerrar_conexion() {
        try {
            if (conexionBD != null && !conexionBD.isClosed()) {
                conexionBD.close();
                System.out.println("Conexión Cerrada...");
            }
        } catch (SQLException ex) {
           
                    
                    }
    }
}