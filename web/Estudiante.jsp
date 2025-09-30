<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.TipoSangre" %>
<%@page import="java.util.HashMap" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Estudiantes UMG</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <style>
        .table-primary {
            background-color: #cfe2ff !important;
        }
    </style>
</head>
<body>
<div class="container mt-4">
    <h1 class="text-center mb-4">Formulario Estudiantes</h1>

    <form action="sr_estudiante" method="post" class="row g-3 needs-validation" novalidate id="formEstudiante">
        <div class="col-md-6">
            <label for="txt_id" class="form-label">ID</label>
            <input type="text" class="form-control" id="txt_id" name="txt_id" value="0" readonly>
        </div>
        <div class="col-md-6">
            <label for="txt_carne" class="form-label">Carné</label>
            <input type="text" class="form-control" id="txt_carne" name="txt_carne" maxlength="4" required>
        </div>
        <div class="col-md-4">
            <label for="txt_nombres" class="form-label">Nombres</label>
            <input type="text" class="form-control" id="txt_nombres" name="txt_nombres" required>
        </div>
        <div class="col-md-4">
            <label for="txt_apellidos" class="form-label">Apellidos</label>
            <input type="text" class="form-control" id="txt_apellidos" name="txt_apellidos" required>
        </div>
        <div class="col-md-4">
            <label for="txt_direccion" class="form-label">Dirección</label>
            <input type="text" class="form-control" id="txt_direccion" name="txt_direccion">
        </div>
        <div class="col-md-4">
            <label for="txt_telefono" class="form-label">Teléfono</label>
            <input type="text" class="form-control" id="txt_telefono" name="txt_telefono">
        </div>
        <div class="col-md-4">
            <label for="txt_correo" class="form-label">Correo Electrónico</label>
            <input type="email" class="form-control" id="txt_correo" name="txt_correo">
        </div>
        <div class="col-md-4">
            <label for="drop_tipo_sangre" class="form-label">Tipo de Sangre</label>
            <select class="form-select" id="drop_tipo_sangre" name="drop_tipo_sangre" required>
                <option selected disabled value="">Elige Tipo de Sangre</option>
                <%
                    TipoSangre ts = new TipoSangre();
                    HashMap<String,String> tipos = ts.leer();
                    for(String key : tipos.keySet()){
                        out.println("<option value='"+ key +"'>"+ tipos.get(key) +"</option>");
                    }
                %>
            </select>
        </div>
        <div class="col-md-4">
            <label for="txt_fn" class="form-label">Fecha de Nacimiento</label>
            <input type="date" class="form-control" id="txt_fn" name="txt_fn" required>
        </div>

        <div class="col-md-12 mt-3">
            <button class="btn btn-primary btn-lg" id="btn_crear" name="btn_crear" value="crear"><i class="bi bi-floppy-fill"></i> Crear</button>
            <button class="btn btn-success btn-lg" id="btn_actualizar" name="btn_actualizar" value="actualizar"><i class="bi bi-pencil-fill"></i> Actualizar</button>
            <button class="btn btn-danger btn-lg" id="btn_borrar" name="btn_borrar" value="borrar"><i class="bi bi-trash3-fill"></i> Borrar</button>
        </div>
    </form>

  

<script src="https://code.jquery.com/jquery-3.7.1.min.js" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
<script>
$(document).ready(function(){

    let selectedRow = null;

    // Validación Bootstrap
    (() => {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
                if(!form.checkValidity()){
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);
        });
    })();

    // Limpiar input hidden de borrado si existe antes de crear o actualizar
    $('#btn_crear, #btn_actualizar').on('click', function(){
        $('#hidden_borrar').remove();
    });

    // Rellenar formulario al hacer clic en fila
    $('#tbl_estudiantes').on('click', 'tr', function(){
        if(selectedRow) $(selectedRow).removeClass('table-primary');
        selectedRow = this;
        $(this).addClass('table-primary');

        let $tr = $(this);
        let id = $tr.data('id') || '';
        let id_ts = $tr.data('id_ts') || '';
        let carne = $tr.find('td').eq(0).text();
        let nombres = $tr.find('td').eq(1).text();
        let apellidos = $tr.find('td').eq(2).text();
        let direccion = $tr.find('td').eq(3).text();
        let telefono = $tr.find('td').eq(4).text();
        let correo = $tr.find('td').eq(5).text();
        let nacimiento = $tr.find('td').eq(7).text();

        // Convertir DD/MM/YYYY a YYYY-MM-DD si aplica
        if(nacimiento.includes('/')){
            let parts = nacimiento.split('/');
            nacimiento = parts[2]+'-'+parts[1]+'-'+parts[0];
        }

        $("#txt_id").val(id);
        $("#txt_carne").val(carne);
        $("#txt_nombres").val(nombres);
        $("#txt_apellidos").val(apellidos);
        $("#txt_direccion").val(direccion);
        $("#txt_telefono").val(telefono);
        $("#txt_correo").val(correo);
        $("#drop_tipo_sangre").val(id_ts);
        $("#txt_fn").val(nacimiento);
    });

    // Confirmación al presionar Borrar
    $('#btn_borrar').on('click', function(e){
        e.preventDefault();
        if(confirm("¿Está seguro que desea eliminar este estudiante?")){
            // Añadir input hidden solo al borrar
            if($('#hidden_borrar').length === 0){
                $('<input>').attr({
                    type: 'hidden',
                    id: 'hidden_borrar',
                    name: 'btn_borrar',
                    value: 'borrar'
                }).appendTo('#formEstudiante');
            }
            $('#formEstudiante')[0].submit();
        }
    });

});
</script>
</body>
</html>
