# Metodos HTTP

API utilizada:
https://jsonplaceholder.typicode.com/posts

## 1. GET

**Funcion:** Obtener informacion de un recurso.

**URL:**
https://jsonplaceholder.typicode.com/posts/1

**Body:** No necesita body.

**Codigo de respuesta esperado:** 200 OK.

**Ejemplo con Fetch:**

```javascript
fetch("https://jsonplaceholder.typicode.com/posts/1")
.then(response => {
    console.log("Estado:", response.status);
    return response.json();
})
.then(data => console.log(data));
```

## 2. POST

**Funcion:** Crear un nuevo recurso.

**URL:**
https://jsonplaceholder.typicode.com/posts

**Body:**

```json
{
  "title": "Mi publicacion",
  "body": "Ejemplo de POST",
  "userId": 1
}
```

**Codigo de respuesta esperado:** 201 Created.

**Ejemplo con Fetch:**

```javascript
fetch("https://jsonplaceholder.typicode.com/posts", {
    method: "POST",
    headers: {
        "Content-Type": "application/json"
    },
    body: JSON.stringify({
        title: "Mi publicacion",
        body: "Ejemplo de POST",
        userId: 1
    })
})
.then(response => {
    console.log("Estado:", response.status);
    return response.json();
})
.then(data => console.log(data));
```

## 3. PUT

**Funcion:** Reemplazar completamente un recurso.

**URL:**
https://jsonplaceholder.typicode.com/posts/1

**Body:**

```json
{
  "id": 1,
  "title": "Nuevo titulo",
  "body": "Contenido actualizado",
  "userId": 1
}
```

**Codigo de respuesta esperado:** 200 OK.

**Ejemplo con Fetch:**

```javascript
fetch("https://jsonplaceholder.typicode.com/posts/1", {
    method: "PUT",
    headers: {
        "Content-Type": "application/json"
    },
    body: JSON.stringify({
        id: 1,
        title: "Nuevo titulo",
        body: "Contenido actualizado",
        userId: 1
    })
})
.then(response => {
    console.log("Estado:", response.status);
    return response.json();
})
.then(data => console.log(data));
```

## 4. PATCH

**Funcion:** Modificar parcialmente un recurso.

**URL:**
https://jsonplaceholder.typicode.com/posts/1

**Body:**

```json
{
  "title": "Titulo modificado"
}
```

**Codigo de respuesta esperado:** 200 OK.

**Ejemplo con Fetch:**

```javascript
fetch("https://jsonplaceholder.typicode.com/posts/1", {
    method: "PATCH",
    headers: {
        "Content-Type": "application/json"
    },
    body: JSON.stringify({
        title: "Titulo modificado"
    })
})
.then(response => {
    console.log("Estado:", response.status);
    return response.json();
})
.then(data => console.log(data));
```

## 5. DELETE

**Funcion:** Eliminar un recurso.

**URL:**
https://jsonplaceholder.typicode.com/posts/1

**Body:** No necesita body.

**Codigo de respuesta esperado:** 200 OK.

**Ejemplo con Fetch:**

```javascript
fetch("https://jsonplaceholder.typicode.com/posts/1", {
    method: "DELETE"
})
.then(response => {
    console.log("Estado:", response.status);
    return response.json();
})
.then(data => console.log(data));
```

## Diferencia entre PUT y PATCH

PUT reemplaza completamente la informacion de un recurso, mientras PATCH modifica solamente los campos que se indican.

## Resultados de pruebas

Los ejemplos fueron realizados sobre JSONPlaceholder.

Esta API simula las operaciones. Los cambios no se almacenan permanentemente, por lo que un GET posterior no mostrara necesariamente las modificaciones realizadas.


## Resultados de las pruebas realizadas con Thunder Client

| Metodo | Codigo HTTP | Resultado |
|--------|-------------|-----------|
| GET | 200 OK | Correcto, se obtuvieron los datos del registro. |
| POST | 201 Created | Correcto, se simulo la creacion de un registro. |
| PUT | 200 OK | Correcto, se actualizaron los datos completos. |
| PATCH | 200 OK | Correcto, se modifico parcialmente el registro. |
| DELETE | 200 OK | Correcto, se simulo la eliminacion del registro. |

## Herramienta utilizada

Thunder Client, extension de Visual Studio Code.

## API utilizada

https://jsonplaceholder.typicode.com/posts