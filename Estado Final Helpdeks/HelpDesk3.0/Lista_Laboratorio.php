<?php 
session_start();
if (!isset($_SESSION['isLogged']) || $_SESSION['isLogged'] !== true) {
    header("Location: Login.php");
    exit();
}
require 'assets/php/conexion.php'; 
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="assets/css/reportes.css">
    <title>Lista Laboratorios</title>
</head>
<body>
    <?php require_once 'layouts/Header.php'; ?>

    <h1 style="text-align: center;">Laboratorios</h1>
    <form class="selector_laboratorio" method="GET">
        <label for="laboratorio">Seleccionar laboratorio:</label>
        <select id="laboratorio" name="laboratorio">
                <option value="">-- Selecciona una opción --</option>
                <option value="LDR">Laboratorio de Redes</option>
                <option value="LIA">Laboratorio de IA</option>
                <option value="LDS">Laboratorio de Sistemas</option>
                <option value="LWI">Laboratorio de Web</option>
                <option value="LTI">Laboratorio de TI</option>
                <option value="LIS">Laboratorio de Seguridad</option>
                <option value="LTE">Laboratorio de Electrónica</option>
                <option value="PRU">Laboratorio de Prueba</option>
            </select>
        <button type="submit">Mostrar</button>
    </form>

    <div class="table-container">
        <?php
        if (isset($_GET['laboratorio']) && $_GET['laboratorio'] !== '') {
            $laboratorio = $_GET['laboratorio'];

            // Validar contra lista blanca
            $permitidos = ['LDR', 'LIA', 'LDS', 'LWI', 'LTI', 'LIS', 'LTE', 'PRU'];
            if (in_array($laboratorio, $permitidos)) {
                $sql = "SELECT * FROM computadoras WHERE LAB = ?";
                $stmt = $conexion->prepare($sql);
                $stmt->bind_param("s", $laboratorio);
                $stmt->execute();
                $resultado = $stmt->get_result();

                if ($resultado && $resultado->num_rows > 0) {
                    echo '<table>
                            <thead>
                                <tr>
                                    <th>Descripción</th>
                                    <th>Marca</th>
                                    <th>Modelo</th>
                                    <th>Numero Serie</th>
                                    <th>Numero ITJMM</th>
                                    <th>Mesa</th>
                                    <th>Numero Posición</th>
                                    <th>SO</th>
                                    <th>Procesador</th>
                                    <th>RAM</th>
                                    <th>Disco Duro</th>
                                    <th>Tarjeta</th>
                                    <th>Estado</th>
                                </tr>
                            </thead>
                            <tbody>';

                    while ($fila = $resultado->fetch_assoc()) {
                        echo '<tr>';
                        echo '<td>' . htmlspecialchars($fila['Descripcion']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Marca']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Modelo']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Numero_Serie']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Numero_ITJMM']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Mesa']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Numero_Posicion']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['SO']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Procesador']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['RAM']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Disco_Duro']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Tarjeta']) . '</td>';
                        echo '<td>' . htmlspecialchars($fila['Estado']) . '</td>';
                        echo '</tr>';
                    }

                    echo '</tbody></table>';
                } else {
                    echo "<p>No se encontraron datos en el laboratorio seleccionado.</p>";
                    $stmt->close();
                }
            } else {
                echo "<p>Laboratorio no permitido.</p>";
            }
        } else {
            echo "<p style='text-align: center;'>Por favor selecciona un laboratorio para mostrar los reportes.</p>";
        }
        ?>
    </div>

    <footer>
        <div class="logo-footer-izquierdo">
            <p>&copy; 2025 Realización de Reportes</p>
            <img src="img/Logos/tsj_logo_inferior.png" alt="Logo Footer" style="width: 400px; height: auto;">
        </div>
    </footer>
</body>
</html>
