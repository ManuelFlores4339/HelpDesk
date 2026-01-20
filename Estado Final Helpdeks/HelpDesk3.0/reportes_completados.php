<!-- Código PHP y HTML corregido -->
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
    <title>Reportes Completados</title>
</head>
<body>

<?php require_once 'layouts/Header.php'; ?>

<main>
    <div class="report-container">
        <div class="report-header">
            <span>ID</span>
            <span>Laboratorio</span>
            <span>Numero ITJMM</span>
            <span>Mesa</span>
            <span>Reportante</span>
            <span>Problema</span>
            <span>Prioridad</span>
            <span>Estatus</span>
            <span>Técnico Asignado</span>
            <span>Acciones</span>
        </div>

        <?php
        $query = "SELECT r.ID_Reporte,
    c.LAB,
    c.Numero_ITJMM,
    c.Mesa,
    ur.Nombre AS Reportante,
    r.Problema,
    r.Prioridad,
    r.Estatus,
    ut.Nombre AS Tecnico
FROM reportes r
JOIN computadoras c ON r.id_computadora = c.ID
LEFT JOIN usuarios ur ON r.id_reportante = ur.idusuarios
LEFT JOIN usuarios ut ON r.id_tecnico = ut.idusuarios
WHERE r.Estatus = 'Completado'
";
        $resultado = $conexion->query($query);

        if ($resultado && $resultado->num_rows > 0) {
            echo "<div class='report-body'>";

            while ($fila = $resultado->fetch_assoc()) {
    echo "<div class='report-item'>";
    echo "<span>" . htmlspecialchars($fila['ID_Reporte']) . "</span>";
    echo "<span>" . htmlspecialchars($fila['LAB']) . "</span>";
    echo "<span>" . htmlspecialchars($fila['Numero_ITJMM']) . "</span>";
    echo "<span>" . htmlspecialchars($fila['Mesa']) . "</span>";
    echo "<span>" . htmlspecialchars($fila['Reportante']) . "</span>";
    echo "<span>" . htmlspecialchars($fila['Problema']) . "</span>";

    $prioridades = [
        1 => "Muy baja",
        2 => "Baja",
        3 => "Alta",
        4 => "Crítica"
    ];
    $clase = "p" . intval($fila['Prioridad']);
    echo "<span class='prioridad $clase'>" . ($prioridades[$fila['Prioridad']] ?? 'Desconocida') . "</span>";

    echo "<span>" . htmlspecialchars($fila['Estatus']) . "</span>";
    echo "<span>" . htmlspecialchars($fila['Tecnico'] ?? 'Sin asignar') . "</span>";

    echo "<div class='actions'>";
    echo "<form method='GET' action='assets/php/generar_pdf.php' target='_blank'>";
    echo "<input type='hidden' name='id' value='" . $fila['ID_Reporte'] . "'>";
    echo "<button type='submit' class='btn-descargar'>📥 Descargar</button>";
    echo "</form>";
    echo "</div>";
    echo "</div>";
}

            echo "</div>";
        } else {
            echo "<div class='no-reports'>No hay reportes completados.</div>";
        }
        ?>
    </div>
</main>

<?php require_once 'layouts/Footer.php'; ?>
</body>
</html>