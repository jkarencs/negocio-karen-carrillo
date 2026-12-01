
# Documentacion de PokeAPI

## 1. Descripcion

Se desarrollo una aplicacion web que permite buscar
informacion de diferentes Pokemon utilizando la API publica PokeAPI.

## 2. API utilizada

https://pokeapi.co/api/v2/pokemon/{nombre}

## 3. Tecnologias utilizadas

- HTML5
- CSS3
- JavaScript
- Fetch API
- Async/Await
- PokeAPI

## 4. Funcionamiento

El usuario escribe el nombre de un Pokemon en el campo
de busqueda y presiona el boton Buscar.

La aplicacion realiza una solicitud a la PokeAPI
utilizando Fetch API.

## 5. Informacion mostrada

- Nombre del Pokemon.
- Imagen.
- Tipos.
- Peso en kilogramos.
- Altura en metros.

## 6. Manejo de errores

Se utiliza async/await para esperar la respuesta
de la API.

Se utiliza try/catch para controlar posibles errores.

Se comprueba response.ok para verificar que la respuesta
de la API sea correcta.

Mientras se realiza la consulta se muestra el mensaje
"Cargando...".

Si el Pokemon no existe, se muestra un mensaje de error.

## 7. Conversion de unidades

El peso se recibe en hectogramos y se divide entre 10
para convertirlo a kilogramos.

La altura se recibe en decimetros y se divide entre 10
para convertirla a metros.

## 8. Evidencias

Se incluyen las siguientes capturas:

- capturas/pokemon-encontrado.png
- capturas/pokemon-error.png
