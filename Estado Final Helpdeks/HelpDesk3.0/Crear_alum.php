<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Crear Cuenta de Alumno</title>
    <link rel="stylesheet" href="assets/css/estilos_login.css">
</head>
<body>
    <header>
        <div class="navbar">
            <img src="img/Logos/tsj_logo.png" alt="Logo" style="width: 200px; height: auto;">
        </div>
    </header>

    <main>
        <h1>Crear Cuenta</h1>
        <form action="assets/php/registro_alum.php" method="POST">
            <input type="text" placeholder="Nombre" name="Nombre" required>
            <input type="email" placeholder="Correo" name="Correo" required>
            <input type="text" placeholder="numero de control" name="num_emp" required>
            <select name="Puesto" required>
                <option value="" disabled selected>Selecciona un rol</option>
                <option value="Alumno">Alumno</option>
            </select>
            <button type="submit">registrar Usuario</button>
        </form>
    </main>

    <footer>
        <div class="logo-footer-izquierdo">
            <p>&copy; 2025 Realización de Reportes</p>
            <img src="img/Logos/tsj_logo_inferior.png" alt="Logo Footer" style="width: 400px; height: auto; align-items: center;">
        </div>
    </footer>
</body>
</html>
