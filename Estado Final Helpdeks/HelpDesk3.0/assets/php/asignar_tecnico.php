<?php
session_start();
require_once 'conexion.php';
require_once '../email/Exception.php';
require_once '../email/PHPMailer.php';
require_once '../email/SMTP.php';

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $id_reporte = $_POST['id_reporte'] ?? 0;
    $id_tecnico = $_POST['tecnico'] ?? 0;

    if ($id_reporte <= 0 || $id_tecnico <= 0) {
        echo "<script>alert('ID de reporte o técnico inválido.'); window.history.back();</script>";
        exit;
    }

    // Obtener datos del técnico
    $stmt = $conexion->prepare("SELECT Nombre, Correo FROM usuarios WHERE idusuarios = ?");
    $stmt->bind_param("i", $id_tecnico);
    $stmt->execute();
    $resultado = $stmt->get_result();

    if ($resultado->num_rows === 0) {
        echo "<script>alert('Técnico no encontrado.'); window.history.back();</script>";
        exit;
    }

    $tecnico_data = $resultado->fetch_assoc();
    $tecnico = $tecnico_data['Nombre'];
    $tecnico_email = $tecnico_data['Correo'];
    $stmt->close();

    // Actualizar reporte
    $stmt_update = $conexion->prepare("UPDATE reportes SET id_tecnico = ? WHERE ID_Reporte = ?");
    if (!$stmt_update) {
        echo "<script>alert('Error al preparar UPDATE en reportes: " . $conexion->error . "'); window.history.back();</script>";
        exit;
    }
    $stmt_update->bind_param("ii", $id_tecnico, $id_reporte);
    $stmt_update->execute();
    $stmt_update->close();

    // Actualizar seguimiento con nombre del técnico y fecha
    $fecha_asignacion = date("Y-m-d");
    $updateSeguimiento = $conexion->prepare("UPDATE seguimiento_reportes SET tecnico_asignado = ?, fecha_asignacion = ? WHERE id_reporte = ?");
    $updateSeguimiento->bind_param("ssi", $tecnico, $fecha_asignacion, $id_reporte);
    $updateSeguimiento->execute();
    $updateSeguimiento->close();

    // Enviar correo al técnico con botón de acceso
    $mail = new PHPMailer(true);
    try {
        $mail->isSMTP();
        $mail->Host       = 'smtp.gmail.com';
        $mail->SMTPAuth   = true;
        $mail->Username   = 'za19011237@zapopan.tecmm.edu.mx'; // Remitente
        $mail->Password   = 'naem gfre jlsy ujfe';              // Contraseña de aplicación
        $mail->SMTPSecure = 'tls';
        $mail->Port       = 587;

        $mail->setFrom('za19011237@zapopan.tecmm.edu.mx', 'HELPDESK');
        $mail->addAddress($tecnico_email, $tecnico_nombre);

        $mail->isHTML(true);
        $mail->Subject = 'Se te ha asignado un nuevo ticket de servicio';

        // Diseño visual mejorado con botón de acceso
        $mail->Body = "
        <!DOCTYPE html>
        <html lang='es'>
        <head>
            <meta charset='UTF-8'>
            <title>Asignación de Ticket de Servicio</title>
            <style>
                @import url('https://fonts.googleapis.com/css2?family=Oswald:wght@300;400;500&display=swap');
                * { font-family: 'Oswald', sans-serif; box-sizing: border-box; margin: 0; padding: 0; }
                body { background: #F5F5F5; padding: 20px; text-align: center; }
                .container { max-width: 600px; background: #00A29A; padding: 20px; margin: auto; border-radius: 10px; }
                .header h1 { color: #FFFFFF; font-size: 2rem; margin-bottom: 10px; }
                .body p { color: #FFFFFF; font-size: 1.2rem; line-height: 1.5; }
                .ticket-info { background: #FFFFFF; padding: 15px; border-radius: 5px; margin: 20px 0; }
                .ticket-info p { color: #333; font-weight: bold; }
                .footer { color: #FFFFFF; font-size: 0.9rem; margin-top: 20px; }
                .button-container { margin-top: 20px; }
                .button { background: #FFFFFF; color: #00A29A; padding: 12px 20px; text-decoration: none; font-weight: bold; border-radius: 5px; display: inline-block; }
                .button:hover { background: #F5F5F5; }
            </style>
        </head>
        <body>
            <div class='container'>
                <div class='header'>
                    <h1>¡Nuevo Ticket Asignado!</h1>
                </div>
                <div class='body'>
                    <p>Hola <strong>{$tecnico_nombre}</strong>, se te ha asignado un nuevo ticket de servicio.</p>
                    <div class='ticket-info'>
                        <p><strong>ID del Ticket:</strong> {$id_reporte}</p>
                        <p><strong>Fecha de Asignación:</strong> {$fecha_asignacion}</p>
                    </div>
                    <p>Por favor, ingresa a la plataforma para revisar los detalles y atenderlo.</p>

                    <div class='button-container'>
                        <a href='http://localhost:3000/Login.php' class='button'>Acceder a la Plataforma</a>
                    </div>
                </div>
                <div class='footer'>
                    <p>Si tienes dudas sobre este ticket, comunícate con el área de soporte técnico.</p>
                </div>
            </div>
        </body>
        </html>";

        $mail->send();
        echo "<script>alert('Técnico asignado y notificación enviada.'); window.location.href='../../Reportes.php';</script>";
    } catch (Exception $e) {
        echo "<script>alert('Técnico asignado, pero ocurrió un error al enviar el correo: {$mail->ErrorInfo}'); window.location.href='../../Reportes.php';</script>";
    }
} else {
    echo "<script>alert('Método no permitido.'); window.location.href='../../Reportes.php';</script>";
}
?>