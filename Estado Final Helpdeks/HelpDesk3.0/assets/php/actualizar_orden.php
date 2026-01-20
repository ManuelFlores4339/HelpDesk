<?php
session_start();

if (!isset($_SESSION['isLogged']) || $_SESSION['isLogged'] !== true) {
    header("Location: Login.php");
    exit();
}

require 'conexion.php';
require_once '../email/Exception.php';
require_once '../email/PHPMailer.php';
require_once '../email/SMTP.php';

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

// Función para enviar correos
function enviarCorreo($correo, $nombre, $asunto, $cuerpoHtml) {
    $mail = new PHPMailer(true);
    try {
        $mail->isSMTP();
        $mail->Host       = 'smtp.gmail.com';
        $mail->SMTPAuth   = true;
        $mail->Username   = 'za19011237@zapopan.tecmm.edu.mx';
        $mail->Password   = 'naem gfre jlsy ujfe';
        $mail->SMTPSecure = 'tls';
        $mail->Port       = 587;

        $mail->setFrom('za19011237@zapopan.tecmm.edu.mx', 'Sistema de Reportes ITJMM');
        $mail->addAddress($correo, $nombre);
        $mail->addEmbeddedImage('../../img/Logos/tsj_logo_inferior.png', 'header_cid');

        $mail->isHTML(true);
        $mail->Subject = $asunto;
        $mail->Body = $cuerpoHtml;

        $mail->send();
    } catch (Exception $e) {
        error_log("Error al enviar correo: " . $mail->ErrorInfo);
    }
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $id_reporte = $_POST['id_reporte'] ?? 0;
    $estatus = $_POST['estatus'] ?? '';
    $prioridad = $_POST['prioridad'] ?? '';
    $usuario_actual = $_SESSION['nombre'] ?? 'Usuario desconocido';

    // Obtener técnico asignado (si existe)
   $stmt_tecnico = $conexion->prepare("
    SELECT u.Correo, u.Nombre 
    FROM reportes r 
    INNER JOIN usuarios u ON r.id_tecnico = u.idusuarios 
    WHERE r.ID_Reporte = ? AND r.id_tecnico IS NOT NULL
");
    $stmt_tecnico->bind_param("i", $id_reporte);
    $stmt_tecnico->execute();
    $resultado = $stmt_tecnico->get_result();
    $tecnico = ($resultado && $resultado->num_rows > 0) ? $resultado->fetch_assoc() : null;
    $stmt_tecnico->close();

    // Cambios por estatus
    if ($estatus === "Pendiente" && $tecnico) {
        $mensaje = "
        <html><body style='font-family: Oswald, sans-serif; background-color: #f44336; color: #fff; padding: 20px;'>
        <div style='background-color: #c62828; padding: 20px; border-radius: 10px;'>
            <h2>Hola {$tecnico['Nombre']},</h2>
            <p>El reporte con ID <strong>{$id_reporte}</strong> ha sido desasignado por <strong>{$usuario_actual}</strong>.</p>
            <p>Nuevo estatus: <strong>Pendiente</strong>.</p>
        </div>
        <div style='text-align: center; margin-top: 20px;'>
            <img src='cid:header_cid' style='width: 200px; height: auto;'>
        </div>
        <p style='text-align:center;'>*******************<br><strong>ESTE CORREO ES SOLO INFORMATIVO</strong><br>*******************</p>
        </body></html>";
        enviarCorreo($tecnico['Correo'], $tecnico['Nombre'], "Desasignación de reporte", $mensaje);

        $stmt = $conexion->prepare("UPDATE reportes SET Estatus = ?, id_tecnico = NULL WHERE ID_Reporte = ?");
        $stmt->bind_param("si", $estatus, $id_reporte);
        $stmt->execute();
        $stmt->close();

        echo "<script>alert('El reporte con ID {$id_reporte} ha sido actualizado a Pendiente'); window.location.href='../../Reportes.php';</script>";
    }

    if ($estatus === "En Revision" && $tecnico) {
        $mensaje = "
        <html><body style='font-family: Oswald, sans-serif; background-color: #00A29A; color: #fff; padding: 20px;'>
        <div style='background-color: #007c76; padding: 20px; border-radius: 10px;'>
            <h2>Hola {$tecnico['Nombre']},</h2>
            <p>El estatus del reporte con ID <strong>{$id_reporte}</strong> ha cambiado a <strong>En Revisión</strong>.</p>
        </div>
        <div style='text-align: center; margin-top: 20px;'>
            <img src='cid:header_cid' style='width: 200px; height: auto;'>
        </div>
        <p style='text-align:center;'>*******************<br><strong>ESTE CORREO ES SOLO INFORMATIVO</strong><br>*******************</p>
        </body></html>";
        enviarCorreo($tecnico['Correo'], $tecnico['Nombre'], "Reporte en revisión", $mensaje);

         $stmt = $conexion->prepare("UPDATE reportes SET Estatus = ? WHERE ID_Reporte = ?");
        $stmt->bind_param("si", $estatus, $id_reporte);
        $stmt->execute();
        $stmt->close();

        // Insertar fecha de reparacion en la bd
        $fecha_reparacion = date("Y-m-d");
        $stmtFechaRep = $conexion->prepare("UPDATE seguimiento_reportes SET fecha_reparacion = ? WHERE id_reporte = ?");
        $stmtFechaRep->bind_param("si", $fecha_reparacion, $id_reporte);
        $stmtFechaRep->execute();
        $stmtFechaRep->close();
        echo "<script>alert('El reporte con ID {$id_reporte} ha sido actualizado a Revision'); window.location.href='../../Reportes.php';</script>";
    }

    if ($estatus === "Completado" && $tecnico) {
        $mensaje = "
        <html>
        <body style='font-family: Oswald, sans-serif; background-color: #4CAF50; color: #fff; padding: 20px;'>
        <div style='background-color: #388E3C; padding: 20px; border-radius: 10px;'>
            <h2>Hola {$tecnico['Nombre']},</h2>
            <p>El reporte con ID <strong>{$id_reporte}</strong> ha sido marcado como <strong>Completado</strong> por <strong>{$usuario_actual}</strong>.</p>
        </div>
        <div style='text-align: center; margin-top: 20px;'>
            <img src='cid:header_cid' style='width: 200px; height: auto;'>
        </div>
        <p style='text-align:center;'>*******************<br><strong>ESTE CORREO ES SOLO INFORMATIVO</strong><br>*******************</p>
        </body></html>";
        enviarCorreo($tecnico['Correo'], $tecnico['Nombre'], "Reporte finalizado", $mensaje);

        $stmt = $conexion->prepare("UPDATE reportes SET Estatus = ? WHERE ID_Reporte = ?");
        $stmt->bind_param("si", $estatus, $id_reporte);
        $stmt->execute();
        $stmt->close();
    
        // Insertar fecha de finalizacion en la bd
        $fecha_finalizacion = date("Y-m-d");
        $stmtFechaFin = $conexion->prepare("UPDATE seguimiento_reportes SET fecha_finalizacion = ? WHERE id_reporte = ?");
        $stmtFechaFin->bind_param("si", $fecha_finalizacion, $id_reporte);
        $stmtFechaFin->execute();
        $stmtFechaFin->close();

        echo "<script>alert('¡El reporte con ID {$id_reporte} ha sido marcado como completado por {$usuario_actual}!'); window.location.href='../../Reportes.php';</script>";
        exit();
    }

    // Si hay prioridad, actualiza también
    if (!empty($prioridad)) {
        $stmt = $conexion->prepare("UPDATE reportes SET Prioridad = ? WHERE ID_Reporte = ?");
        $stmt->bind_param("si", $prioridad, $id_reporte);
        $stmt->execute();
        $stmt->close();

        echo "<script>alert('Prioridad actualiada correctamente.'); window.location.href='../../Reportes.php';</script>";
    }
}
