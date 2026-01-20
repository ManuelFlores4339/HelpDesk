<?php
// Incluir el archivo de conexión a la base de datos
include("conexion.php");

// Verificar si se envió el formulario
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Validar que existan todos los campos requeridos
    if (
        isset($_POST['Nombre']) && !empty($_POST['Nombre']) &&
        isset($_POST['Correo']) && !empty($_POST['Correo']) &&
        isset($_POST['num_emp']) && !empty($_POST['num_emp']) &&
        isset($_POST['Puesto']) && !empty($_POST['Puesto'])
    ) {
        // Escapar los datos
        $Nombre = mysqli_real_escape_string($conexion, $_POST['Nombre']);
        $Correo = mysqli_real_escape_string($conexion, $_POST['Correo']);
        $numEmp = mysqli_real_escape_string($conexion, $_POST['num_emp']);
        $Puesto = trim(mysqli_real_escape_string($conexion, $_POST['Puesto']));

        // Verificar si ya existe por correo o nombre
        $sqlCorreo = "SELECT idusuarios FROM usuarios WHERE Correo = '$Correo'";
        $sqlNombre = "SELECT idusuarios FROM usuarios WHERE Nombre = '$Nombre'";
        $resCorreo = $conexion->query($sqlCorreo);
        $resNombre = $conexion->query($sqlNombre);

        if ($resCorreo->num_rows > 0 || $resNombre->num_rows > 0) {
            echo "<script>
                    alert('El correo o nombre ya está registrado.');
                    window.location = '../../Crear_alum.html';
                  </script>";
            exit();
        }

        // Encriptar la contraseña
        $numEmpHash = password_hash($numEmp, PASSWORD_BCRYPT);

        // Insertar en la base de datos (guardamos el número real, no el hash porque no se usa para login)
        $sqlInsert = "INSERT INTO usuarios (Nombre, Correo, Numero_Empleado, Puesto)
                      VALUES ('$Nombre', '$Correo', '$numEmp', '$Puesto')";
        if ($conexion->query($sqlInsert)) {
            echo "<script>
                    alert('Usuario registrado exitosamente.');
                    window.location = '../../Login.php';
                  </script>";
        } else {
            echo "<script>
                    alert('Error al registrar el usuario: " . $conexion->error . "');
                    window.location = '../../Crear_alum.html';
                  </script>";
        }
    } else {
        echo "<script>
                alert('Todos los campos son obligatorios.');
                window.location = '../../Crear.alum.html';
              </script>";
    }
} else {
    echo "<script>
            alert('Acceso inválido al formulario.');
            window.location = '../../Crear_alum.html';
          </script>";
}
?>
