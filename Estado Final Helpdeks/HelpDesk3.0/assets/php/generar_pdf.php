<?php
session_start();
if (!isset($_SESSION['isLogged']) || $_SESSION['isLogged'] !== true) {
    header("Location: ../../Login.php");
    exit();
}

require '../../assets/php/conexion.php';

// Validar ID del reporte
$id = isset($_GET['id']) && is_numeric($_GET['id']) ? intval($_GET['id']) : 0;
if ($id <= 0) {
    echo "<h1>ID de reporte inválido.</h1>";
    exit();
}

// Consulta corregida
$query = $conexion->prepare("
    SELECT r.*, 
           c.LAB, c.Mesa, c.Numero_ITJMM, c.Descripcion, c.Numero_Serie,
           u1.Nombre AS Reportante,
           u2.Nombre AS Tecnico,
           s.fecha_reporte AS f1, 
           s.fecha_prioridad AS f2, 
           s.fecha_asignacion AS f3, 
           s.fecha_reparacion AS f4, 
           s.fecha_finalizacion AS f5, 
           s.tecnico_asignado
    FROM reportes r
    JOIN computadoras c ON r.id_computadora = c.id
    LEFT JOIN usuarios u1 ON r.id_reportante = u1.idusuarios
    LEFT JOIN usuarios u2 ON r.id_tecnico = u2.idusuarios
    LEFT JOIN seguimiento_reportes s ON r.ID_Reporte = s.id_reporte
    WHERE r.ID_Reporte = ?
");

$query->bind_param("i", $id);
$query->execute();
$resultado = $query->get_result();
$reporte = $resultado->fetch_assoc();

if (!$reporte) {
    echo "<h1>Reporte no encontrado</h1>";
    exit();
}

// Definir prioridad
$prioridades = [1 => "Muy baja", 2 => "Baja", 3 => "Alta", 4 => "Crítica"];
$prioridad = $prioridades[$reporte['Prioridad']] ?? 'Desconocida';

?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Reporte</title>
    <style>
        body { font-family: Arial; margin: 40px; text-align: center; }
        h1 { font-size: 28pt; margin-bottom: 10px; }
        .info { font-size: 13pt; margin: 5px 0; }
        .logo { width: 230px; }
        .linea-img { margin: 30px 0; width: 100%; max-width: 700px; }
        table { margin: 0 auto; text-align: center; }
        td { padding: 10px; width: 140px; vertical-align: top; }
        .rojo { color: red; }
        .negrita { font-weight: bold; }
        #btn-imprimir { margin-top: 30px; padding: 10px 20px; font-size: 16px; background-color: #4CAF50; color: white; border: none; cursor: pointer; }
        @media print { #btn-imprimir { display: none; } }
    </style>
</head>
<body>
    <?php
$tipo_equipo = ucfirst(strtolower($reporte['Descripcion']));
?>

    <img src="../../img/Logos/tsj_logo.png" class="logo" alt="Logo">
    <h1>Reporte de problemas resueltos</h1>

    <p class="info"><span class="negrita">Nombre del Laboratorio:</span> <?= htmlspecialchars($reporte['LAB']) ?></p>
    <p class="info"><span class="negrita">Mesa:</span> <?= htmlspecialchars($reporte['Mesa']) ?></p>
    <p class="info"><span class="negrita">Reportante:</span> <?= htmlspecialchars($reporte['Reportante']) ?></p>
    <p class="info"><span class="negrita">Problema:</span> <?= htmlspecialchars($reporte['Problema']) ?></p>
    <p class="info"><span class="negrita">Descripción del Problema:</span> <?= htmlspecialchars($reporte['Descripcion_Problema']) ?></p>
    <p class="info"><span class="negrita">Dispositivo y N° Serie:</span> <?= htmlspecialchars($tipo_equipo) ?> con número de serie: <?= htmlspecialchars($reporte['Numero_Serie']) ?></p>
    <p class="info"><span class="negrita">Prioridad:</span> <?= $prioridad ?></p>
    <p class="info"><span class="negrita">Estatus:</span> <?= htmlspecialchars($reporte['Estatus']) ?></p>

    <h2>SEGUIMIENTO DE REPORTE</h2>
    <img src="../../img/seguimiento_linea.png" alt="Seguimiento" class="linea-img">

    <table>
        <tr>
            <td>
                <p>El problema se reportó el día</p>
                <p class="rojo"><?= htmlspecialchars($reporte['f1']) ?></p>
            </td>
            <td>
                <p>Se asignó la prioridad de</p>
                <p class="rojo">"<?= $prioridad ?>"</p>
                <p>el día</p>
                <p class="rojo"><?= htmlspecialchars($reporte['f2']) ?></p>
            </td>
            <td>
                <p>Se asignó al técnico</p>
                <p class="rojo"><?= htmlspecialchars($reporte['Tecnico'] ?? 'No asignado') ?></p>
                <p>el día</p>
                <p class="rojo"><?= htmlspecialchars($reporte['f3']) ?></p>
            </td>
            <td>
                <p>Se empezó a trabajar el día</p>
                <p class="rojo"><?= htmlspecialchars($reporte['f4']) ?></p>
            </td>
            <td>
                <p>Se terminó su reparación el día</p>
                <p class="rojo"><?= htmlspecialchars($reporte['f5']) ?></p>
            </td>
        </tr>
    </table>

    <button id="btn-imprimir" onclick="window.print()" title="guardar como PDF">🖨 Guardar PDF</button>

</body>
</html>