<?php
session_start();
require_once 'conexion.php';
require_once '../email/Exception.php';
require_once '../email/PHPMailer.php';
require_once '../email/SMTP.php';

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = trim($_POST['email']);

    $stmt = $conexion->prepare("SELECT idusuarios FROM usuarios WHERE Correo = ?");
    $stmt->bind_param("s", $email);
    $stmt->execute();
    $stmt->store_result();

    if ($stmt->num_rows === 1) {
        function generarContrasena() {
            $letras = substr(str_shuffle("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"), 0, 3);
            $numeros = substr(str_shuffle("0123456789"), 0, 2);
            return $letras . $numeros;
        }

        $nueva = generarContrasena(); 
        $stmt->close();

        $stmt2 = $conexion->prepare("UPDATE usuarios SET Numero_Empleado = ? WHERE Correo = ?");
        $stmt2->bind_param("ss", $nueva, $email);
        if ($stmt2->execute()) {
            $mail = new PHPMailer(true);
            try {
                $mail->isSMTP();
                $mail->Host       = 'smtp.gmail.com';
                $mail->SMTPAuth   = true;
                $mail->Username   = 'za19011237@zapopan.tecmm.edu.mx';
                $mail->Password   = 'naem gfre jlsy ujfe';
                $mail->SMTPSecure = 'tls';
                $mail->Port       = 587;

                $mail->setFrom('za19011237@zapopan.tecmm.edu.mx', 'HELPDESK');
                $mail->addAddress($email); 
                $mail->isHTML(true);
                $mail->Subject = 'Recuperación de contraseña';
                $mail->Body = "Hola,<br><br>Tu nueva contraseña es: <strong>$nueva</strong><br> Puedes iniciar sesión con ella y ya dentro del sistema cambiarla.";

                $mail->send();
                $_SESSION['mensaje'] = "Se ha enviado una nueva contraseña a tu correo.";
                $_SESSION['ok'] = true;
            } catch (Exception $e) {
                $_SESSION['mensaje'] = "Error al enviar correo: " . $mail->ErrorInfo;
            }
        } else {
            $_SESSION['mensaje'] = "Error al actualizar contraseña.";
        }
        $stmt2->close();
    } else {
        $_SESSION['mensaje'] = "El correo no está registrado.";
    }

    $conexion->close();
    header("Location: Recu_Contra.php");
    exit();
}

// Mostrar mensaje después de redirección
$mensaje = $_SESSION['mensaje'] ?? '';
$esExito = $_SESSION['ok'] ?? false;
unset($_SESSION['mensaje'], $_SESSION['ok']);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Recuperar Contraseña</title>
    <link rel="stylesheet" href="../../assets/css/Recu.css">
</head>
<body>
<header>
    <div class="navbar">
        <img src="/HelpDesk3.0/img/Logos/tsj_logo.png" alt="Logo" style="width: 200px; height: auto;">
    </div>
</header>

<main>
    <h2>Recuperación de Contraseña</h2>
    <form method="POST">
        <h3>Ingresa tu correo</h3>
        <label>Se enviará tu nueva contraseña al correo. Posteriormente podrás cambiarla dentro de la aplicación.</label>
        <input type="email" name="email" required>
        <button type="submit">Enviar nueva contraseña</button>
        <?php if (!empty($mensaje)): ?>
            <p class="success"><?= htmlspecialchars($mensaje) ?></p>
        <?php endif; ?>
    </form>
</main>

<?php if ($esExito): ?>
<script>
    setTimeout(() => {
        window.location.href = "../../Login.php";
    }, 2000); // Espera 2 segundos antes de redirigir
</script>
<?php endif; ?>

</body>
</html>
