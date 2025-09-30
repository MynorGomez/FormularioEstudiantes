package modelo;

import java.sql.*;
import java.util.HashMap;

public class TipoSangre {
    Conexion cn = new Conexion();

    public HashMap<String, String> leer() {
        HashMap<String, String> tipos = new HashMap<>();
        try {
            // Abrir la conexión antes de usarla
            cn.abrir_conexion();

            Statement st = cn.conexionBD.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM tipos_sangre");

            while (rs.next()) {
                tipos.put(rs.getString("id_tipo_sangre"), rs.getString("sangre"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            cn.cerrar_conexion();  // Cerrar siempre la conexión
        }
        return tipos;
    }
}
