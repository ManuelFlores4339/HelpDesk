<?php
session_start();
if (!isset($_SESSION['isLogged']) || $_SESSION['isLogged'] !== true) {
    header("Location: Login.php");
    exit();
}

require 'assets/php/conexion.php';

// Verificación de la sesión del técnico
$nombre_tecnico = trim($_SESSION['Nombre'] ?? '');
if (empty($nombre_tecnico)) {
    echo "Error: No se ha definido un técnico en la sesión.";
    exit();
}

?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="assets/css/reportes.css">
    <title>Mis Reportes</title>
</head>
<body>

<?php require_once 'layouts/Header.php'; ?>

<!-- Modal para asignar técnico -->
<div id="modalAsignar" class="modal">
    <?php
    $query_tecnicos = "SELECT idusuarios, Nombre FROM usuarios WHERE Puesto = 'Tecnico Mantenimiento'";
    $resultado_tecnicos = $conexion->query($query_tecnicos);
    ?>
    <div class="modal-contenido">
        <div class="modal-header">
            <h2>Asignar Técnico</h2>
            <span class="cerrar" id="cerrar-tecnico">&times;</span>
        </div>
        <form action="assets/php/asignar_tecnico.php" method="POST">
            <input type="hidden" name="id_reporte" id="modal_id_reporte">
            <label for="tecnico">Selecciona un técnico:</label>
            <select name="tecnico" id="tecnico-select" required>
                <option value="">-- Selecciona un técnico --</option>
                <?php while ($tecnico = $resultado_tecnicos->fetch_assoc()): ?>
                    <option value="<?php echo htmlspecialchars($tecnico['idusuarios']); ?>">
                        <?php echo htmlspecialchars($tecnico['Nombre']); ?>
                    </option>
                <?php endwhile; ?>
            </select>
            <button type="submit">Asignar</button>
        </form>
    </div>
</div>

<!-- Modal para actualizar estatus -->
<div id="modalEstatus" class="modal">
    <div class="modal-contenido">
        <div class="modal-header">
            <h2>Actualizar Orden</h2>
            <span class="cerrar" id="cerrar-estatus">&times;</span>
        </div>
        <form action="assets/php/actualizar_orden.php" method="POST">
            <input type="hidden" name="id_reporte" id="modal_estatus_id_reporte">
            <label for="estatus">Actualizar estatus:</label>
            <select name="estatus" id="estatus">
                <option value="Pendiente">Pendiente</option>
                <option value="En Revision">En Revisión</option>
                <option value="Completado">Completado</option>
            </select>
            <button type="submit">Actualizar</button>
        </form>
    </div>
</div>

<main>
    <div class="report-container">
        <div class="report-header">
            <span>Laboratorio</span>
            <span>Equipo</span>
            <span>Número ITJMM</span>
            <span>Mesa</span>
            <span>Reportante</span>
            <span>Problema</span>
            <span>Prioridad</span>
            <span>Estatus</span>
            <span>Técnico Asignado</span>
            <span>Acciones</span>
        </div>

        <?php
        $query = "SELECT 
                    r.ID_Reporte,
                    c.LAB,
                    CONCAT(c.Descripcion, ' - ', c.Marca, ' ', c.Modelo) AS Equipo, 
                    c.Numero_ITJMM, 
                    c.Mesa, 
                    ru.Nombre AS Reportante, 
                    r.Problema, 
                    r.Prioridad, 
                    r.Estatus, 
                    tu.Nombre AS Tecnico
                  FROM reportes r
                  JOIN computadoras c ON r.id_computadora = c.id
                  LEFT JOIN usuarios ru ON r.id_reportante = ru.idusuarios
                  LEFT JOIN usuarios tu ON r.id_tecnico = tu.idusuarios
                  WHERE tu.Nombre = ? AND r.Estatus IN ('Pendiente', 'En Revision')";

        $stmt = $conexion->prepare($query);
        $stmt->bind_param("s", $nombre_tecnico);
        $stmt->execute();
        $resultado = $stmt->get_result();

        if ($resultado && $resultado->num_rows > 0) {
            echo "<div class='report-body'>";
            while ($fila = $resultado->fetch_assoc()) {
                echo "<div class='report-item'>";
                echo "<span>" . htmlspecialchars($fila['LAB']) . "</span>";
                echo "<span>" . htmlspecialchars($fila['Equipo'] ?? 'Sin equipo') . "</span>";
                echo "<span>" . htmlspecialchars($fila['Numero_ITJMM'] ?? 'Sin número') . "</span>";
                echo "<span>" . htmlspecialchars($fila['Mesa']) . "</span>";
                echo "<span>" . htmlspecialchars($fila['Reportante'] ?? 'Sin reportante') . "</span>";
                echo "<span>" . htmlspecialchars($fila['Problema'] ?? 'Sin problema') . "</span>";

               if ($fila['Prioridad'] == 1) {
                    echo "<span class='prioridad p1'>Muy baja</span>";
                } elseif ($fila['Prioridad'] == 2) {
                    echo "<span class='prioridad p2'>Baja</span>";
                } elseif ($fila['Prioridad'] == 3) {
                    echo "<span class='prioridad p3'>Alta</span>";
                } else {
                    echo "<span class='prioridad p4'>Crítica</span>";
                }

                $estatusColor = [
                    "Pendiente" => "estado pendiente",
                    "En Revision" => "estado revision",
                    "Completado" => "estado completado"
                ];
                echo "<span class='{$estatusColor[$fila['Estatus'] ?? '']}'>{$fila['Estatus']}</span>";

                echo "<span class='tecnico'>" . (!empty($fila['Tecnico']) ? htmlspecialchars($fila['Tecnico']) : 'Sin Asignar') . "</span>";

                echo "<div class='actions'>";
                echo '<button type="button" onclick="abrirModalEstatus(' . $fila['ID_Reporte'] . ')">Actualizar orden</button>';
                echo "</div></div>";
            }
            echo '</div>';
        } else {
            echo "<div class='no-reports'>No hay reportes asignados a ti.</div>";
        }
        ?>
    </div>

    <script src="assets/js/actualizar_estatus.js"></script>
</main>

<?php require_once 'layouts/Footer.php'; ?>
</body>
</html>