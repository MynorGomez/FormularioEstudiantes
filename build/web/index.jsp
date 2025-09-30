<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Estudiante" %>
<%@page import="javax.swing.table.DefaultTableModel" %>
<!DOCTYPE html>
<html>
<head>
    <title>UMG Boca - Inicio</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous" />
</head>
<body>
    <div class="container mt-4">
        <h1 class="mb-4">Lista de Estudiantes</h1>

        <!-- Botón Nuevo que abre el modal con formulario vacío -->
        <button type="button" class="btn btn-primary mb-3" id="btnNuevo" data-bs-toggle="modal" data-bs-target="#modalEstudiante">
            Nuevo
        </button>

        <!-- Tabla con id para jQuery -->
        <div class="table-responsive">
            <table id="tbl_estudiantes" class="table table-hover table-dark">
                <thead>
                    <tr>
                        <th>Carné</th>
                        <th>Nombres</th>
                        <th>Apellidos</th>
                        <th>Dirección</th>
                        <th>Teléfono</th>
                        <th>Correo</th>
                        <th>Tipo Sangre</th>
                        <th>Nacimiento</th>
                    </tr>    
                </thead>
                <tbody>
                    <%
                        Estudiante estudiante = new Estudiante();
                        DefaultTableModel tabla = estudiante.leer();
                        for(int t=0; t<tabla.getRowCount(); t++){
                    %>
                    <tr data-id="<%= tabla.getValueAt(t, 0) %>" data-id_ts="<%= tabla.getValueAt(t, 9) %>">
                        <td><%= tabla.getValueAt(t, 1) %></td>
                        <td><%= tabla.getValueAt(t, 2) %></td>
                        <td><%= tabla.getValueAt(t, 3) %></td>
                        <td><%= tabla.getValueAt(t, 4) %></td>
                        <td><%= tabla.getValueAt(t, 5) %></td>
                        <td><%= tabla.getValueAt(t, 6) %></td>
                        <td><%= tabla.getValueAt(t, 7) %></td>
                        <td><%= tabla.getValueAt(t, 8) %></td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Modal con formulario incluido -->
    <div class="modal fade" id="modalEstudiante" tabindex="-1" aria-labelledby="modalEstudianteLabel" aria-hidden="true">
      <div class="modal-dialog modal-lg">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="modalEstudianteLabel">Formulario Estudiante</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
          </div>
          <div class="modal-body">
              <jsp:include page="Estudiante.jsp"/>
          </div>
        </div>
      </div>
    </div>

    <!-- jQuery y Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>

    <script>
    $(document).ready(function() {
        // Al hacer clic en una fila, abrir modal y rellenar formulario
        $('#tbl_estudiantes tbody').on('click', 'tr', function() {
            var $tr = $(this);
            var id = $tr.data('id');
            var id_ts = $tr.data('id_ts');
            var carne = $tr.find("td").eq(0).html();
            var nombres = $tr.find("td").eq(1).html();
            var apellidos = $tr.find("td").eq(2).html();
            var direccion = $tr.find("td").eq(3).html();
            var telefono = $tr.find("td").eq(4).html();
            var correo = $tr.find("td").eq(5).html();
            var tipo_sangre = $tr.find("td").eq(6).html();
            var nacimiento = $tr.find("td").eq(7).html();

            // Rellenar formulario
            $("#txt_id").val(id);
            $("#txt_carne").val(carne);
            $("#txt_nombres").val(nombres);
            $("#txt_apellidos").val(apellidos);
            $("#txt_direccion").val(direccion);
            $("#txt_telefono").val(telefono);
            $("#txt_correo").val(correo);
            $("#drop_tipo_sangre").val(id_ts);
            $("#txt_fn").val(nacimiento);

            // Abrir modal
            var modal = new bootstrap.Modal(document.getElementById('modalEstudiante'));
            modal.show();
        });

        // Al hacer clic en "Nuevo", limpiar formulario para crear nuevo estudiante
        $('#btnNuevo').on('click', function() {
            $("#txt_id").val("0");
            $("#txt_carne").val("");
            $("#txt_nombres").val("");
            $("#txt_apellidos").val("");
            $("#txt_direccion").val("");
            $("#txt_telefono").val("");
            $("#txt_correo").val("");
            $("#drop_tipo_sangre").val("");
            $("#txt_fn").val("");
        });
    });
    </script>
</body>
</html>