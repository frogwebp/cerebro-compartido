// Agenda DevFest: lista de charlas leída desde data/agenda.json.
// Sin build ni dependencias (ver cerebro/Decisiones/0001-app-sin-build.md).

const lista = document.getElementById("lista-charlas");
const estado = document.getElementById("estado");

async function cargarAgenda() {
  const respuesta = await fetch("data/agenda.json");
  if (!respuesta.ok) {
    throw new Error(`No se pudo cargar la agenda (${respuesta.status})`);
  }
  return respuesta.json();
}

function ordenarPorHora(charlas) {
  return [...charlas].sort((a, b) => a.hora.localeCompare(b.hora));
}

function crearTarjeta(charla) {
  const item = document.createElement("li");
  item.className = "charla";
  item.dataset.id = charla.id;

  const hora = document.createElement("span");
  hora.className = "charla-hora";
  hora.textContent = charla.hora;

  const titulo = document.createElement("h2");
  titulo.className = "charla-titulo";
  titulo.textContent = charla.titulo;

  const ponente = document.createElement("p");
  ponente.className = "charla-ponente";
  ponente.textContent = charla.ponente;

  const track = document.createElement("span");
  track.className = "charla-track";
  track.dataset.track = charla.track;
  track.textContent = charla.track;

  item.append(hora, titulo, ponente, track);
  return item;
}

function mostrarCharlas(charlas) {
  lista.replaceChildren(...charlas.map(crearTarjeta));
  estado.textContent = charlas.length === 0 ? "No hay charlas para mostrar." : "";
}

cargarAgenda()
  .then((charlas) => mostrarCharlas(ordenarPorHora(charlas)))
  .catch((error) => {
    estado.textContent = error.message;
  });
