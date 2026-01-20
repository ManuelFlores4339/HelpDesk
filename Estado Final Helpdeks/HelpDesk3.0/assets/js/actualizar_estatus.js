const modalEstatus = document.getElementById("modalEstatus");
const spanCerrarEstatus = document.getElementById("cerrar-estatus");

function abrirModalEstatus(idReporte) {
    document.getElementById("modal_estatus_id_reporte").value = idReporte;
    modalEstatus.style.display = "block";
}

spanCerrarEstatus.onclick = function () {
    modalEstatus.style.display = "none";
}

window.onclick = function (event) {
    if (event.target === modal) {
        modal.style.display = "none";
    } else if (event.target === modalEstatus) {
        modalEstatus.style.display = "none";
    }
}
