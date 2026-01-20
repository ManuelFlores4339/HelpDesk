<?php
session_start();
if (!isset($_SESSION['isLogged']) || $_SESSION['isLogged'] !== true) {
    header("Location: Login.php");
    exit();
}

require_once 'assets/php/conexion.php';

// Consulta para obtener todos los equipos del laboratorio LIA
$query = "SELECT id, Marca, Modelo, Numero_Serie, Numero_ITJMM, SO, Procesador, RAM, Disco_Duro, Tarjeta, Estado, Descripcion FROM computadoras WHERE LAB = 'LIA'";
$resultado = $conexion->query($query);

// Clasificar los equipos
$cpus = [];
$monitores = [];
$laptops = [];

while ($row = $resultado->fetch_assoc()) {
    $desc = strtolower(trim($row['Descripcion']));

    if (strpos($desc, 'cpu') !== false) {
        $cpus[] = $row;
    } elseif (strpos($desc, 'monitor') !== false) {
        $monitores[] = $row;
    } elseif (strpos($desc, 'laptop') !== false || strpos($desc, 'laptop') !== false) {
        $laptops[] = $row;
    }
}
?>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Levantar Reporte</title>
    <link rel="stylesheet" href="assets/css/levantar_reporte.css">
    <link rel="stylesheet" href="assets/css/LIA.css?v=3">
</head>
<body>

<?php require_once 'layouts/Header.php'; ?>

<main>
    <div class="content-form">
        <h1>Laboratorio LIA</h1>

        <form method="POST" action="assets/php/procesar_reporte.php">
            <input type="hidden" name="laboratorio" value="LIA">
            <input type="hidden" name="numero_itjmm" id="numero_itjmm">

            <div class="form-input">
                <label for="equipo">Selecciona el equipo:</label>
                <select id="equipo" name="equipo" required>
                    <option value="">--Seleccionar equipo--</option>

                    <optgroup label="CPU">
                        <?php
                        $contadorCPU = 1;
                        foreach ($cpus as $row):
                        ?>
<option 
    value="<?= htmlspecialchars($row['Numero_Serie']) ?>" 
    data-itjmm="<?= htmlspecialchars($row['Numero_ITJMM']) ?>">
    <?= $contadorCPU . ".- CPU - " . htmlspecialchars($row['Marca']) . " " . htmlspecialchars($row['Modelo']) . " (" . htmlspecialchars($row['Numero_Serie']) . ")" ?>
</option>
                        <?php 
                        $contadorCPU++;
                        endforeach;
                        ?>
                    </optgroup>

                    <optgroup label="Monitor">
                        <?php
                        $contadorMonitor = 1;
                        foreach ($monitores as $row):
                        ?>
                            <option 
                               value="<?= htmlspecialchars($row['Numero_Serie']) ?>" 
    data-itjmm="<?= htmlspecialchars($row['Numero_ITJMM']) ?>">
    <?= $contadorMonitor . ".- Monitor - " . htmlspecialchars($row['Marca']) . " " . htmlspecialchars($row['Modelo']) . " (" . htmlspecialchars($row['Numero_Serie']) . ")" ?>
</option>
                        <?php 
                        $contadorMonitor++;
                        endforeach;
                        ?>
                    </optgroup>

                    <optgroup label="Laptop">
                        <?php
                        $contadorLaptop = 1;
                        foreach ($laptops as $row):
                        ?>
                            <option 
                                value="<?= htmlspecialchars($row['Numero_Serie']) ?>" 
    data-itjmm="<?= htmlspecialchars($row['Numero_ITJMM']) ?>">
    <?= $contadorLaptop . ".- Laptop - " . htmlspecialchars($row['Marca']) . " " . htmlspecialchars($row['Modelo']) . " (" . htmlspecialchars($row['Numero_Serie']) . ")" ?>
</option>
                        <?php 
                        $contadorLaptop++;
                        endforeach;
                        ?>
                    </optgroup>
                </select>
            </div>

            <div class="form-input">
                <label for="problema">Selecciona el tipo de problema:</label>
                <select id="problema" name="problema" required>
                    <option value="">--Seleccionar problema--</option>
                    <optgroup label="Problemas del CPU" id="problemas-cpu">
                        <option value="No enciende">No enciende</option>
                        <option value="Se apaga repentinamente">Se apaga repentinamente</option>
                        <option value="No arranca el sistema operativo">No arranca el sistema operativo</option>
                        <option value="Ruidos extraños (clicks, zumbidos)">Ruidos extraños (clicks, zumbidos)</option>
                        <option value="Lentitud extrema o bloqueos">Lentitud extrema o bloqueos</option>
                    </optgroup>
                    <optgroup label="Problemas del Monitor" id="problemas-monitor">
                        <option value="Pantalla negra o sin imagen">Pantalla negra o sin imagen</option>
                        <option value="Parpadeo o distorsión de imagen">Parpadeo o distorsión de imagen</option>
                        <option value="Colores alterados o manchas">Colores alterados o manchas</option>
                        <option value="Líneas verticales u horizontales">Líneas verticales u horizontales</option>
                        <option value="Sonido de chasquidos o ruidos internos">Sonido de chasquidos o ruidos internos</option>
                    </optgroup>
                     <optgroup label="Problemas de Laptop" id="problemas-laptop">
                        <option value="No enciende">No enciende</option>
                        <option value="Se apaga repentinamente">Se apaga repentinamente</option>
                        <option value="No arranca el sistema operativo">No arranca el sistema operativo</option>
                        <option value="Ruidos extraños (clicks, zumbidos)">Ruidos extraños (clicks, zumbidos)</option>
                        <option value="Lentitud extrema o bloqueos">Lentitud extrema o bloqueos</option>
                         <option value="Pantalla negra o sin imagen">Pantalla negra o sin imagen</option>
                        <option value="Parpadeo o distorsión de imagen">Parpadeo o distorsión de imagen</option>
                        <option value="Colores alterados o manchas">Colores alterados o manchas</option>
                        <option value="Líneas verticales u horizontales">Líneas verticales u horizontales</option>
                        <option value="Sonido de chasquidos o ruidos internos">Sonido de chasquidos o ruidos internos</option>
                    </optgroup>
                </select>
            </div>

            <div class="form-input">
                <label for="descripcion">Descripción del problema:</label>
                <textarea id="descripcion" name="descripcion" placeholder="Describe el problema con el equipo" required></textarea>
            </div>

            <button type="submit">Generar reporte</button>
        </form>
    </div>

<div class="croquis-container">
        <img id="imagenLaboratorio" src="img/Croquis/LIA.png" alt="Imagen del laboratorio">
      <button class="croquis-button pc-1" onclick="mostrarInfo(this)">PC 1</button>
        <button class="croquis-button pc-2" onclick="mostrarInfo(this)">PC 2</button>
        <button class="croquis-button pc-3" onclick="mostrarInfo(this)">PC 3</button>
        <button class="croquis-button pc-4" onclick="mostrarInfo(this)">PC 4</button>
        <button class="croquis-button pc-5" onclick="mostrarInfo(this)">PC 5</button>
        <button class="croquis-button pc-6" onclick="mostrarInfo(this)">PC 6</button>
        <button class="croquis-button pc-7" onclick="mostrarInfo(this)">PC 7</button>
        <button class="croquis-button pc-8" onclick="mostrarInfo(this)">PC 8</button>
        <button class="croquis-button pc-9" onclick="mostrarInfo(this)">PC 9</button>
        <button class="croquis-button pc-10" onclick="mostrarInfo(this)">PC 10</button>
        <button class="croquis-button pc-11" onclick="mostrarInfo(this)">PC 11</button>
        <button class="croquis-button pc-12" onclick="mostrarInfo(this)">PC 12</button>
        <button class="croquis-button pc-13" onclick="mostrarInfo(this)">PC 13</button>
        <button class="croquis-button pc-14" onclick="mostrarInfo(this)">PC 14</button>
        <button class="croquis-button pc-15" onclick="mostrarInfo(this)">PC 15</button>
        <button class="croquis-button pc-16" onclick="mostrarInfo(this)">PC 16</button>
        <button class="croquis-button pc-17" onclick="mostrarInfo(this)">PC 17</button>
        <button class="croquis-button pc-18" onclick="mostrarInfo(this)">PC 18</button>
        <button class="croquis-button pc-19" onclick="mostrarInfo(this)">PC 19</button>
        <button class="croquis-button pc-20" onclick="mostrarInfo(this)">PC 20</button>
        <button class="croquis-button pc-21" onclick="mostrarInfo(this)">PC 21</button>
        <button class="croquis-button pc-22" onclick="mostrarInfo(this)">PC 22</button>
        <button class="croquis-button pc-23" onclick="mostrarInfo(this)">PC 23</button>
        <button class="croquis-button pc-24" onclick="mostrarInfo(this)">PC 24</button>
        

</div>

    <div id="modal" class="modal">
  <div class="modal-content">
    <span class="cerrar" onclick="cerrarModal()">&times;</span>
    <div id="contenidoModal">Cargando...</div>
  </div>
</div>
</main>

<script>
document.getElementById("equipo").addEventListener("change", function() {
    const selectedOption = this.options[this.selectedIndex];
    const itjmm = selectedOption.getAttribute("data-itelseif (strpos($desc, 'laptop') !== false || strpjmm");
    document.getElementById("numero_itjmm").value = itjmm || "";

    const problemaSelect = document.getElementById("problema");
    const grupoCPU = document.getElementById("problemas-cpu");
        const grupoLP = document.getElementById("problemas-laptop");
    const grupoMonitor = document.getElementById("problemas-monitor");

    const texto = selectedOption.textContent.toLowerCase();

    if (texto.includes("cpu")) {
        grupoCPU.style.display = "block";
        grupoMonitor.style.display = "none";
        grupoLP.style.display = "none";
    } else if (texto.includes("monitor")) {
        grupoCPU.style.display = "none";
        grupoLP.style.display = "none";
        grupoMonitor.style.display = "block";
    } else if (texto.includes("laptop") || texto.includes("laptop")) {
        grupoLP.style.display = "block";
        grupoCPU.style.display = "none";
        grupoMonitor.style.display = "none";

    }

    problemaSelect.value = "";
});

function seleccionarEquipo(numeroSerie, itjmm, tipo) {
    const select = document.getElementById("equipo");
    const opciones = Array.from(select.options);

    let encontrada = false;
    for (let i = 0; i < opciones.length; i++) {
        if (String(opciones[i].value) === String(numeroSerie)) {
            select.selectedIndex = i;
            encontrada = true;
            break;
        }
    }

    if (!encontrada) {
        console.warn("Equipo con número de serie no encontrado:", numeroSerie);
    }

    // Actualiza el campo oculto con el número ITJMM
    document.getElementById("numero_itjmm").value = itjmm || "";

    // Muestra el grupo de problemas correspondiente
    document.getElementById("problemas-cpu").style.display = tipo === "cpu" ? "block" : "none";
    document.getElementById("problemas-monitor").style.display = tipo === "monitor" ? "block" : "none";
    document.getElementById("problemas-laptop").style.display = tipo === "laptop" ? "block" : "none";

    // Limpia selección previa de tipo de problema
    document.getElementById("problema").value = "";

    // Dispara manualmente el evento change para que el sistema actualice el ITJMM también desde el listener
    select.dispatchEvent(new Event("change", { bubbles: true }));

    cerrarModal();
}

function mostrarInfo(boton) {
    const nombre = boton.textContent.trim();
    const numero = nombre.split(" ")[1];
    const url = `assets/php/obtener_computadora.php?posicion=${numero}&lab=LIA`;

    fetch(url)
        .then(response => {
            if (!response.ok) {
                throw new Error(`Error en la respuesta: ${response.status}`);
            }
            return response.json();
        })
        .then(data => {
            if (data.error) {
                document.getElementById("contenidoModal").innerHTML = `<p>${data.error}</p>`;
            } else {
                const cpu = data.cpu || {};
                const monitor = data.monitor || {};
                const esLaptop = cpu.Descripcion && cpu.Descripcion.toLowerCase().includes("laptop");


                let contenido = `
                    <h3>${nombre}</h3>
                    <hr>
                    <strong>${esLaptop ? 'Laptop' : 'CPU'}</strong><br>
                    <b>Marca:</b> ${cpu.Marca || '-'}<br>
                    <b>Modelo:</b> ${cpu.Modelo || '-'}<br>
                    <b>No. Serie:</b> ${cpu.Numero_Serie || '-'}<br>
                    <b>ITJMM:</b> ${cpu.Numero_ITJMM || '-'}<br>
                    <b>SO:</b> ${cpu.SO || '-'}<br>
                    <b>Procesador:</b> ${cpu.Procesador || '-'}<br>
                    <b>RAM:</b> ${cpu.RAM || '-'}<br>
                    <b>Disco:</b> ${cpu.Disco_Duro || '-'}<br>
                    <b>Tarjeta:</b> ${cpu.Tarjeta || '-'}<br>
                    <b>Estado:</b> ${cpu.Estado || '-'}<br>
    <div style="text-align: center;">
        <button onclick="seleccionarEquipo('${cpu.Numero_Serie}', '${cpu.Numero_ITJMM}', '${esLaptop ? 'laptop' : 'cpu'}')" class="reportar-btn">
            ¿Reportar esta ${esLaptop ? 'Laptop' : 'CPU'}?
        </button>
                    
                `;

              if (!esLaptop && monitor.Numero_Serie) {
    contenido += `
        <hr>
        <strong>Monitor</strong><br>
        <b>Marca:</b> ${monitor.Marca || '-'}<br>
        <b>Modelo:</b> ${monitor.Modelo || '-'}<br>
        <b>No. Serie:</b> ${monitor.Numero_Serie || '-'}<br>
        <b>ITJMM:</b> ${monitor.Numero_ITJMM || '-'}<br>
        <b>Estado:</b> ${monitor.Estado || '-'}<br>
        <div style="text-align: center;">
  <button onclick="seleccionarEquipo('${monitor.Numero_Serie}', '${monitor.Numero_ITJMM}', 'monitor')" class="reportar-btn">
      ¿Reportar este Monitor?
  </button>
    `;
}

                document.getElementById("contenidoModal").innerHTML = contenido;
            }

            document.getElementById("modal").style.display = "flex";
        })
        .catch(error => {
            console.error("Fallo en fetch:", error);
            document.getElementById("contenidoModal").innerHTML = "<p>Error al obtener datos.</p>";
            document.getElementById("modal").style.display = "flex";
        });
}


function cerrarModal() {
    document.getElementById("modal").style.display = "none";
}
</script>

<?php require_once 'layouts/Footer.php'; ?>
</body>
</html>