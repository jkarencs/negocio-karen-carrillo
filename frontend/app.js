const pokemonInput = document.getElementById("pokemonInput");
const buscarBtn = document.getElementById("buscarBtn");

const mensaje = document.getElementById("mensaje");
const resultado = document.getElementById("resultado");

const nombre = document.getElementById("nombre");
const imagen = document.getElementById("imagen");
const tipos = document.getElementById("tipos");
const peso = document.getElementById("peso");
const altura = document.getElementById("altura");

// Funcion para buscar un Pokemon
async function buscarPokemon() {

    const pokemon = pokemonInput.value.trim().toLowerCase();

    // Limpiar resultados anteriores
    resultado.classList.add("oculto");
    mensaje.textContent = "";

    // Validar que el campo no este vacio
    if (pokemon === "") {
        mensaje.textContent = "Por favor, escribe un nombre de Pokemon.";
        return;
    }

    // Mostrar mensaje de carga
    mensaje.textContent = "Cargando...";

    try {

        // Consultar la PokeAPI
        const respuesta = await fetch(
            `https://pokeapi.co/api/v2/pokemon/${pokemon}`
        );

        // Comprobar si la respuesta fue correcta
        if (!respuesta.ok) {
            throw new Error("Pokemon no encontrado");
        }

        // Convertir la respuesta a JSON
        const datos = await respuesta.json();

        // Mostrar nombre
        nombre.textContent = datos.name.toUpperCase();

        // Mostrar imagen
        imagen.src =
            datos.sprites.other["official-artwork"].front_default ||
            datos.sprites.front_default;

        imagen.alt = `Imagen de ${datos.name}`;

        // Mostrar tipos
        tipos.textContent = datos.types
            .map(tipo => tipo.type.name)
            .join(", ");

        // Convertir peso de hectogramos a kilogramos
        peso.textContent = (datos.weight / 10).toFixed(1);

        // Convertir altura de decimetros a metros
        altura.textContent = (datos.height / 10).toFixed(1);

        // Ocultar mensaje y mostrar resultado
        mensaje.textContent = "";
        resultado.classList.remove("oculto");

    } catch (error) {

        // Mostrar mensaje de error
        resultado.classList.add("oculto");

        mensaje.textContent =
            "No se encontro el Pokemon. Verifica el nombre e intenta nuevamente.";

        console.error("Error al buscar Pokemon:", error);
    }
}

// Evento del boton Buscar
buscarBtn.addEventListener("click", buscarPokemon);

// Permitir buscar presionando Enter
pokemonInput.addEventListener("keydown", function(event) {

    if (event.key === "Enter") {
        buscarPokemon();
    }

});
