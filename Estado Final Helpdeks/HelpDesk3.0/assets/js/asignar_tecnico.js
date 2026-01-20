document.addEventListener("DOMContentLoaded", function () {
    const modalAsignar = document.getElementById("modalAsignar");
    const cerrarModal = document.getElementById("cerrar-tecnico");

    window.abrirModalAsignar = function (idReporte) {
        document.getElementById("modal_id_reporte").value = idReporte;
        modalAsignar.style.display = "block";
    };

    cerrarModal.onclick = function () {
        modalAsignar.style.display = "none";
    };

    window.onclick = function (event) {
        if (event.target === modalAsignar) {
            modalAsignar.style.display = "none";
        }
    };
});