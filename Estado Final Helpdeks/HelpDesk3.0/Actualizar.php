<?php session_start();
if (!isset($_SESSION['isLogged']) || $_SESSION['isLogged'] !== true) {
    header("Location: Login.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Actualizar - HelpDesk</title>
    <link rel="stylesheet" href="assets/css/actualizar.css"> 
</head>

<body>
    <?php require_once 'layouts/Header.php'; ?>

    <main>
        <h1>Actualizar Archivos</h1>
        
        <p><strong>Recuerda que tu carga debe de tener el siguiente formato y ser CSV:</strong></p>
        <a href="assets/CargaCSV/Archivo_para_carga_LABS.csv" download class="btn" style="margin-bottom: 20px;"> Descargar formato de ejemplo</a>

        <p>Sube un archivo Excel para actualizar los datos:</p>

        <form action="/HelpDesk3.0/assets/php/actualizar_DB.php" method="post" enctype="multipart/form-data">
            <label for="salon">Selecciona el salón:</label>
            <select name="salon" id="salon" required>
                <option value="" disabled selected>-- Selecciona un salón --</option>
                <option value="LDR">LDR</option>
                <option value="LIA">LIA</option>
                <option value="LDS">LDS</option>
                <option value="LWI">LWI</option>
                <option value="LTI">LTI</option>
                <option value="LIS">LIS</option>
                <option value="LTE">LTE</option>
                <option value="PRU">PRU</option>
            </select>

            <label for="excelFile">Selecciona un archivo Excel (.csv/.xlsx):</label>
            <input type="file" id="excelFile" name="excelFile" accept=".csv" required>

            <button type="submit" class="btn">Cargar Archivo</button>
        </form>
    </main>

    <?php require_once 'layouts/Footer.php'; ?>
</body>

</html>
