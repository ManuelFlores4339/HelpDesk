<?php
require_once 'conexion.php';
session_start();

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $numeroSerie = $_POST['equipo'] ?? '';
    $problema = $_POST['problema'] ?? '';
    $descripcion = $_POST['descripcion'] ?? '';
    $laboratorio = $_POST['laboratorio'] ?? '';
    $id_reportante = $_SESSION['idusuarios'] ?? null;

    if (!$numeroSerie || !$problema || !$descripcion || !$id_reportante) {
        die("Faltan datos obligatorios o sesión inválida.");
    }

    // Obtener datos del equipo por número de serie
$stmt = $conexion->prepare("SELECT ID, Descripcion, Marca, Modelo, Numero_ITJMM, Mesa, LAB FROM computadoras WHERE Numero_Serie = ?");
$stmt->bind_param("s", $numeroSerie); // ✅ Este es el fix
$stmt->execute();
$resultado = $stmt->get_result();
$equipo = $resultado->fetch_assoc();
$stmt->close();

if (!$equipo) {
    die("No se encontró el equipo con número de serie $numeroSerie.");
}

    // Variables necesarias
    $id_equipo = $equipo['ID'];
    $descripcionEquipo = $equipo['Descripcion'];
    $marca = $equipo['Marca'];
    $modelo = $equipo['Modelo'];
    $numeroITJMM = $equipo['Numero_ITJMM'];

    // Insertar en la tabla `reportes`
    $prioridad = 1;
    $estatus = 'Pendiente';
    $id_tecnico = null;

    $insert = $conexion->prepare("INSERT INTO reportes (id_computadora, Problema, Descripcion_Problema, Estatus, id_tecnico, id_reportante, Prioridad) 
                                  VALUES (?, ?, ?, ?, ?, ?, ?)");
    $insert->bind_param("issssii", $id_equipo, $problema, $descripcion, $estatus, $id_tecnico, $id_reportante, $prioridad);

    if ($insert->execute()) {
        $id_nuevo_reporte = $conexion->insert_id;
        $fecha_reporte = date("Y-m-d");
        $fecha_prioridad = $fecha_reporte;

        // Insertar en seguimiento_reportes
        $insertSeguimiento = $conexion->prepare("INSERT INTO seguimiento_reportes (id_reporte, fecha_reporte, fecha_prioridad) VALUES (?, ?, ?)");
        $insertSeguimiento->bind_param("iss", $id_nuevo_reporte, $fecha_reporte, $fecha_prioridad);
        $insertSeguimiento->execute();
        $insertSeguimiento->close();

        // Enviar correo (opcional)
        $to = "destinatario@example.com";
        $subject = "Nuevo Reporte de $laboratorio";
        $message = "Se ha realizado un nuevo reporte con los siguientes datos:\n\n";
        $message .= "Laboratorio: $laboratorio\n";
        $message .= "Tipo: $descripcionEquipo\n";
        $message .= "Marca: $marca\n";
        $message .= "Modelo: $modelo\n";
        $message .= "Número de Serie: $numeroSerie\n";
        $message .= "Número ITJMM: $numeroITJMM\n";
        $message .= "Problema: $problema\n";
        $message .= "Descripción: $descripcion\n";
        mail($to, $subject, $message); // Ignorar errores si falla

        echo "<script>alert('Reporte generado exitosamente.'); window.location.href='../../index.php';</script>";
    } else {
        echo "<script>alert('Error al guardar el reporte: " . $insert->error . "'); window.history.back();</script>";
    }

    $insert->close();
} else {
    echo "<script>alert('Método de solicitud no válido.'); window.location='levantar_reporte.php';</script>";
}
