<?php session_start();
if (!isset($_SESSION['isLogged']) || $_SESSION['isLogged'] !== true) {
    header("Location: Login.php");
    exit();
}

?>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ayuda - Uso de la Página de Reportes</title>
    <link rel="stylesheet" href="assets/css/index.css">
</head>

<body>
    <!-- Barra de navegación -->
    <?php require_once 'layouts/Header.php'; ?>

    <main>
        <!-- Explicación del proceso de creación de reportes en el sistema HelpDesk -->
        <section class="explicacion-reporte" style="padding: 30px; max-width: 900px; margin: auto; font-family: Arial, sans-serif;">
            <h2 style="text-align: center; margin-bottom: 20px;">¿Cómo levantar un reporte en HelpDesk?</h2>

            <ol style="line-height: 1.8; font-size: 1rem;">
                <li><strong>1. Iniciar sesión:</strong>
                    El usuario (profesor o laboratorista) debe acceder al sistema con su cuenta previamente creada.
                </li>

                <li><strong>2. Seleccionar el laboratorio:</strong>
                    Desde el menú desplegable, el usuario elige el laboratorio correspondiente (LDR, LIA, etc.).
                </li>

                <li><strong>3. Elegir el equipo:</strong>
                    El sistema muestra un listado de equipos disponibles en ese laboratorio. Cada equipo está identificado por un ID único (por ejemplo, ID_LDR5).
                </li>

                <li><strong>4. Indicar el problema:</strong>
                    El usuario selecciona un tipo de falla predeterminado (Ej. “No enciende”, “Sin internet”, “Falla de software”) y puede añadir una <strong>descripción detallada</strong> en un campo de texto.
                </li>

                <li><strong>5. Enviar reporte:</strong>
                    Al hacer clic en el botón <em>“Generar reporte”</em>, el sistema guarda la información del equipo y del problema en la base de datos en la tabla <code>reportes</code>, junto con los detalles del laboratorio, la fecha y el estado inicial (<strong>Pendiente</strong>).
                </li>

                <li><strong>6. Confirmación:</strong>
                    Se muestra una notificación emergente al usuario confirmando que el reporte ha sido registrado correctamente.
                </li>
            </ol>

            <p style="margin-top: 30px; text-align: center; font-weight: bold;">
                Este flujo permite a cualquier usuario reportar fallas de forma sencilla, rápida y sin necesidad de papeleo.
            </p>
        </section>

    </main>
    <footer>
        <div class="logo-footer-izquierdo">
            <p>&copy; 2025 Realización de Reportes</p>
            <img src="img/Logos/tsj_logo_inferior.png" alt="Logo Footer" style="width: 400px; height: auto; align-items: center;">
        </div>
    </footer>
</body>

</html>