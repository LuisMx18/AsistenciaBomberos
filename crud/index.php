<?php
$pageTitle = "Lista de Bomberos";
require_once "../config/conexion.php";
require_once "../includes/auth.php";
require_once "../includes/header.php";

$result = mysqli_query($con, "SELECT id, clave, nombre, numero_empleado, puesto, estado FROM bomberos ORDER BY nombre ASC");
?>

<div class="d-flex justify-content-between align-items-center mb-3">
    <h2>Bomberos</h2>
    <!-- Se eliminó el botón de Agregar Bombero -->
</div>

<div class="card card-soft p-3 animate__animated animate__fadeIn">
    <table class="table table-striped table-hover mb-0">
        <thead class="table-dark">
            <tr>
                <th>Clave</th>
                <th>Nombre</th>
                <th>Número de empleado</th>
                <th>Puesto</th>
                <th>Estado</th>
                <!-- Se eliminó la columna Ficha -->
            </tr>
        </thead>
        <tbody>
        <?php if (mysqli_num_rows($result) == 0): ?>
            <tr>
                <td colspan="5" class="text-center">No hay bomberos registrados.</td>
            </tr>
        <?php endif; ?>

        <?php while ($row = mysqli_fetch_assoc($result)): ?>
            <tr>
                <td><?php echo htmlspecialchars($row['clave']); ?></td>
                <td><?php echo htmlspecialchars($row['nombre']); ?></td>
                <td><?php echo htmlspecialchars($row['numero_empleado']); ?></td>
                <td><?php echo htmlspecialchars($row['puesto']); ?></td>
                <td><?php echo $row['estado'] == 1 ? 'Activo' : 'Inactivo'; ?></td>
            </tr>
        <?php endwhile; ?>
        </tbody>
    </table>
</div>

<?php require_once "../includes/footer.php"; ?>
