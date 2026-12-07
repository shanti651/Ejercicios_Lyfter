# 1. Del Cliente al Servidor 

1.1 Cuando se escribe wwww.youtube.com en el navegador(el cliente), el dispositivo que estamos usando se conecta a los servidores de Google para mostrar Youtube y el video. El navegador **solicita** que se abra Youtube y Google que es el servidor **responde** abriendo la URL que se solicitó y repodruciendo el video.

1.2 El DNS traduce wwww.youtube.com en una direccion IP publica para para conectarse directamente al servidor y poder mostrar el contenido del dominio.

1.3 La direccion IP es devuelta por el DNS y asi es que el servidor puede acceder a la URL y mostrar al cliente toda la informacion.

1.4 El servidor, quien es el que guarda la informacion de lo que queremos ver, envia todo eso al cliente para que lo pueda visualizar. 

1.5 HTTP funciona como un protocolo de solicitud y respuesta (request-response) que permite intercambiar datos entre el navegador y el servidor, además de manejar las rutas. Cuando accedemos a https://youtube.com, nuestro navegador envía un request apuntando a esa ruta principal, pero al entrar a ver un video esa ruta cambia por ejemplo a https://youtube.com, haciendo que el request apunte a ese path en específico para pedir ese video; luego el servidor procesa la petición y nos devuelve un response con el contenido para mostrarlo en pantalla. Por otro lado, HTTPS hace exactamente este mismo proceso, pero añade una capa de seguridad (cifrado) para que los datos y las rutas que viajan entre nuestro navegador y el servidor estén encriptados y nadie más pueda leerlos ni modificarlos en el camino

# 2. Frontend y Backend en acción

2.1 en una aap web para agendar citas, el **Frontend** es toda la parte visual que ve el cliente, por ejemplo: formulario de registro, el calendario interactivo para elegir fecha y hora, la lista de médicos/especialidades y los mensajes de confirmación o error, por otra parte, el **Backend** es la parte logica que esta oculta y las bases de datos que verifican si un Dr esta disponible tal dia a tal hora.

2.2 Tres tecnologías posibles para cada uno.
Para el Frontend: React, Angular o Svelte
Para el Backend: Python, Java o Node.js 

2.3 Los 2 son codigos aparte y se comunican a través de la red siguiendo este flujo:
1. API: El backend pone una serie de rutas que actúan como un puente o menú de operaciones permitidas.
2. Protocolo HTTP: Es el idioma o conjunto de reglas bajo el cual viajan los datos por internet entre el navegador y el servidor
3. Request: Cuando el usuaro hace clic en "Confirmar cita", el frontend empaqueta los datos (ID del médico, fecha, hora) y envía una HTTP Request (generalmente de tipo POST) a la API del backend.
4. Response: El backend recibe la petición, valida la disponibilidad, guarda la cita en la base de datos y devuelve una HTTP Response al frontend con un código de estado (por ejemplo, 200 OK si se agendó con éxito, o 409 Conflict si alguien más tomó ese turno segundos antes) para mostrar el aviso correspondiente en pantalla.

# 3. REST vs SOAP vs GraphQL

3.1 

|Tipo|Formato de datos usado|Nivel de flexibilidad|Dificultad de implementación|Uso actual(Alta/Media/Baja)
| **REST** | JSON (principalmente), XML, texto plano | Media (el servidor define la estructura exacta de cada respuesta) | Baja (estándar universal, fácil de aprender y mantener) | Alta |
| **SOAP** | Estrictamente XML | Baja (estructura muy rígida definida por contratos WSDL) | Alta (verboso, configuración compleja y pesado de mantener) | Baja (limitado a sistemas bancarios o legados) |
| **GraphQL** | JSON | Alta (el cliente pide exactamente los campos que necesita, ni más ni menos) | Media-Alta (requiere definir esquemas, resolvers y cuidar el rendimiento en caché) | Media-Alta |

Para una startup moderna, REST es la opción más apropiada para arrancar segun mi investigacion, ¿Porque?...
Primero porque la velocidad de salida al mercado es mas rapida. En una startup el tiempo y el dinero son limitados. REST es el estándar más rápido de programar, probar y desplegar, lo que permite lanzar el producto mínimo viable (MVP) cuanto antes, ademas, la facilidad para contratar y escalar porque muchos desarrolladores frontend o backend domina REST, lo que facilita hacer crecer el equipo sin curvas de aprendizaje largas, adicionalmente, el caché nativo poruqe REST aprovecha directamente el caché estándar del protocolo HTTP, haciendo que la app sea rápida y barata de mantener en servidores.

# 4. Explorando APIs con Postman

Encontre una API llamada: **DragonballAPI** la cual tiene perosnajes de Dragon Ball con infirmacion como nivel de pelea, a que raza pertencen y a que grupo pertencen.

4.2 Configuración en Postman
- Nombre de la colección: DrangonBallAPI
- Solicitudes agregadas: Agregue solo GET porque solo permiria lectura 
  - GET 
 
 4.3 Ejecución y análisis

| Solicitud | Método | Endpoint | Código de estado | Notas |
|-----------|--------|----------|-------------------|-------|
|personaje por ID|GET|https://dragonball-api.com/api/characters/1?id =1|200|Devuelve a Goku|

4.4 Explicación técnica

Consultar un personaje específico (Goku)
El metodo HTTP utilizado fue GET , el Endpoint fue https://dragonball-api.com/api/characters/1?id =1 el Parámetro de ruta fue **/1** correspondiente al ID del personaje, sin body y este retorna un único objeto JSON con toda la información detallada del personaje (ID, nombre, nivel de Ki, descripción, imagen) además de objetos anidados con su planeta de origen (originPlanet) y un arreglo con todas sus transformaciones.
Adicional a la API de Dragon Ball, se utilizó para POST, el endpoint https://api.restful-api.dev/objects para crear un objeto, este no lleva un parametro pero lleva un body el cual fue este: 
{
  "name": "Santi Torrijos",
  "data": {
    "year": 1998,
    "age": 28,
    "nationality": "colombnian"
    
  }
}
con esto creamos un nuevo objeto. Luego, para PUT, modificamos el objeto, con este endpoint: https://api.restful-api.dev/objects/ff808181a2289a8e01a242cdccf125e1, el id, es el id con el que se creo el objeto en el POST y al modificarlo, tuvimos que hacer cambios en el BODY : {
  "name": "Santi Torrijos 2",
  "data": {
    "year": 2000,
    "age": 26,
    "nationality": "costa rica"
    
  }
}
Y finalmente lo eliminamos nada mas poniendo en endpoint correspondiente que es el mismo para el PUT: https://api.restful-api.dev/objects/ff808181a2289a8e01a242cdccf125e1.

4.5 Reflexión final
Puse en practica lo aprendido en el modulo de El Internet poniendo en funcionamiento la teoria de REST y HTTP, ademas, entendí cómo el cliente solicita recursos específicos mediante URLs o Paths y cómo el servidor responde los códigos de estado estándar(ejemplo, 200 para éxito) y formato JSON. Ademas, me familiarice con Postman, es una herramienta muy util y relativamente facil de utilizar. Hare pruebas y ejercicios con APIs que sean de lectura y escritura para poder comprender mejor lo de body.




