package controlador;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Estudiante;

@WebServlet(name = "sr_estudiante", urlPatterns = {"/sr_estudiante"})
public class sr_estudiante extends HttpServlet {

    private Estudiante estudiante;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // === Recibir datos del formulario ===
            int id = Integer.parseInt(request.getParameter("txt_id"));
            String carne = request.getParameter("txt_carne");
            String nombres = request.getParameter("txt_nombres");
            String apellidos = request.getParameter("txt_apellidos");
            String direccion = request.getParameter("txt_direccion");
            String telefono = request.getParameter("txt_telefono");
            String correo = request.getParameter("txt_correo");
            int idTipoSangre = Integer.parseInt(request.getParameter("drop_tipo_sangre"));
            String fechaNac = request.getParameter("txt_fn");

            // === Crear objeto Estudiante (orden correcto) ===
            estudiante = new Estudiante(
                   
                    carne,          // String
                    id,             // int
                    nombres,        // String
                    apellidos,      // String
                    direccion,      // String
                    telefono,       // String
                    correo,         // String
                    idTipoSangre,   // int
                    fechaNac        // String
            );

            // === Detectar qué botón fue presionado ===
            if (request.getParameter("btn_crear") != null) {
                ejecutarAccion(response, estudiante.crear());
            } else if (request.getParameter("btn_actualizar") != null) {
                ejecutarAccion(response, estudiante.actualizar());
            } else if (request.getParameter("btn_borrar") != null) {
                ejecutarAccion(response, estudiante.borrar());
            }

        } catch (NumberFormatException e) {
            response.getWriter().println("<p>Error en datos numéricos: " + e.getMessage() + "</p>");
        }
    }

    private void ejecutarAccion(HttpServletResponse response, int resultado) throws IOException {
        if (resultado > 0) {
            response.sendRedirect("index.jsp");
        } else {
            response.getWriter().println("<p>No se realizó la operación</p>");
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet para gestionar estudiantes";
    }
}
