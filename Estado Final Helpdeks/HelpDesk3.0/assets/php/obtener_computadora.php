<?php
require 'conexion.php';

$lab = $_GET['lab'] ?? '';
$pos = intval($_GET['posicion'] ?? 0);

if (!$lab || $pos <= 0) {
    echo json_encode(["error" => "Datos inválidos."]);
    exit;
}

// 1. Obtener todos los equipos del laboratorio
$stmt = $conexion->prepare("SELECT * FROM computadoras WHERE LAB = ? ORDER BY ID ASC");
$stmt->bind_param("s", $lab);
$stmt->execute();
$result = $stmt->get_result();
$equipos = $result->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// 2. Separar en listas de monitores y principales (CPU/Laptop)
$monitores = [];
$principales = [];

foreach ($equipos as $row) {
    $desc = strtolower(trim($row['Descripcion']));
    if (strpos($desc, 'monitor') !== false) {
        $monitores[] = $row;
    } elseif (strpos($desc, 'cpu') !== false || strpos($desc, 'laptop') !== false || strpos($desc, 'laptob') !== false) {
        $principales[] = $row;
    }
}

// 3. Emparejar por orden lógico
$equipos_logicos = [];
$monitor_index = 0;

foreach ($principales as $principal) {
    $desc = strtolower($principal['Descripcion']);
    if (strpos($desc, 'laptop') !== false || strpos($desc, 'laptob') !== false) {
        // Laptop, sin monitor
        $equipos_logicos[] = ['cpu' => $principal, 'monitor' => null];
    } else {
        // CPU + su monitor (si hay disponible)
        $monitor = $monitores[$monitor_index] ?? null;
        $equipos_logicos[] = ['cpu' => $principal, 'monitor' => $monitor];
        if ($monitor) $monitor_index++;
    }
}

// 4. Obtener el par correspondiente a la posición visual
$index = $pos - 1;
$par = $equipos_logicos[$index] ?? null;

if (!$par || !$par['cpu']) {
    echo json_encode(["error" => "No hay equipo en esa posición."]);
    exit;
}

echo json_encode([
    "cpu" => $par['cpu'],
    "monitor" => $par['monitor']
]);
