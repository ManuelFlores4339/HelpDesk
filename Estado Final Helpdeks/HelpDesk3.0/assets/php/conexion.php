<?php
$servidor = "localhost";
$usuario = "root";
$contrasena = "1346";
$base_datos = "helpdesk2.0";

$conexion = new mysqli($servidor, $usuario, $contrasena, $base_datos);

if ($conexion->connect_error) {
    die("Error de conexión: " . $conexion->connect_error);
}

$conexion->set_charset("utf8mb4");
?>