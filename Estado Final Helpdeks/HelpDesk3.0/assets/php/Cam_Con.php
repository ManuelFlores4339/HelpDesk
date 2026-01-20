<?php
session_start();
require_once 'conexion.php';

if (!isset($_SESSION['id'])) {
    header("Location: ../../Login.php");
    exit();
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nueva = $_POST['nueva'];
    $confirmar = $_POST['confirmar'];
    $idUsuario = $_SESSION['id'];

    if ($nueva !== $confirmar) {
        $_SESSION['mensaje'] = "Las contraseñas no coinciden.";
        $_SESSION['ok'] = false;
    } else {
        $stmt = $conexion->prepare("UPDATE usuarios SET Numero_Empleado = ? WHERE idusuarios = ?");
        $stmt->bind_param("si", $nueva, $idUsuario);

        if ($stmt->execute()) {
            $_SESSION['mensaje'] = "Contraseña actualizada correctamente.";
            $_SESSION['ok'] = true;
        } else {
            $_SESSION['mensaje'] = "Error al actualizar la contraseña.";
            $_SESSION['ok'] = false;
        }

        $stmt->close();
        $conexion->close();
    }

    header("Location: Cam_Con.php");
    exit();
}

$mensaje = $_SESSION['mensaje'] ?? '';
$esExito = $_SESSION['ok'] ?? false;
unset($_SESSION['mensaje'], $_SESSION['ok']);
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Cambiar Contraseña</title>
    <link rel="stylesheet" href="../../assets/css/Cam_Con.css">
</head>
<body>
    <header>
        <div class="navbar">
            <img src="/HelpDesk3.0/img/Logos/tsj_logo.png" alt="Logo" style="width: 200px;">
        </div>
    </header>

    <main>
        <h2>Cambiar Contraseña</h2>
        <form method="POST">
            <label>Nueva contraseña:</label>
            <input type="text" name="nueva" required>

            <label>Confirmar nueva contraseña:</label>
            <input type="text" name="confirmar" required>

            <button type="submit">Actualizar contraseña</button>

            <?php if (!empty($mensaje)) echo "<p class='success'>$mensaje</p>"; ?>
        </form>
    </main>

    <?php if ($esExito): ?>
    <script>
        setTimeout(() => {
            window.location.href = "../../index.php";
        }, 2000);
    </script>
    <?php endif; ?>
</body>
</html>
