# AlpinismoHoy
Exposición del problema existente en relación a la falta de información detallada sobre las condiciones naturales en montaña, concretamente en la provincia de Jaén, en Sierra Magina, en Peña Jaén.


## Problema a resolver

![Fotografía de la tarjeta del cliente](media/foto_cliente.jpg)

Uno de los entornos naturales españoles en los que mas deporte se práctica es la montaña, contamos con numerosos lugares en los que se pueden realizar diferentes deportes, aunque en este caso nos centraremos en el _Alpinismo_ entendido como subir a una montaña utilizando tecnicas de progresión en condiciones de elevada altitud. Estas técnicas engloban la escalada en roca, escalada en hielo, manejo de piolet (Bastón de hierro que se usa para anclarse a un terreno helado), uso de crampones (Botas con puntas para andar por terreno helado), uso de casco y material para resistencia al frio adecuado, el uso o no de las técnicas y materiales citados depende de las condiciones de la ruta en la que nos encontramos.

Cuando uno va a realizar una actividad de alpinismo en un entorno natural debe ser consciente de que no tenemos control sobre las condiciones externas y actuar en consecuencia. Por ello, es de vital importancia tener una previsión de las condiciones para poder elegir cuando se va a realizar la ruta, por donde exactamente y con que equipamiento, de modo que podamos maximizar nuestra propia seguridad. En la mayoria de macizos de España tenemos una previsión detallada tanto a nivel meteorológico como del estado del manto de nieve en caso de que lo haya. Sin embargo, y aqui comienza el problema, en Jaén se carece de tal información, por lo que se complica considerablemente planear una ruta.

El problema concreto se da en el "canuto de peña Jaén", una escarpada pendiente de hielo y roca que se usa para acceder a la montaña homónima. Como ya he mencionado, se carece de un boletín de información detallado que permita conocer las condiciones del momento de la ruta, concretamente, la temperatura que va a hacer junto con la sensación termica, el estado del cielo(cubierto, semicubierto, soleado,lloviendo, nevando, tormenta o granizando), cuanta nieve hay y el estado de dicha nieve ( nieves que se mantienen muy heladas debido a condiciones de mucho frio conllevan el uso de material especifico, mientras que nieves mas blandas alomejor nos obligan a escoger otro itinerario o a usar otro equipo, como raquetas). Para planear una ruta, esto tiene graves ceonsecuencias, puedes llegar al lugar y encontrarte que no hay nieve, que te pille una tormenta, que haya mas nieve de la esperada o que esta este helada, que haga demasiado calor para el equipamiento que se está usando o lo contrario, que haga demasiado frio, cualquiera de estas posibilidad daría lugar a no poder realizar la actividad en condiciones seguras.

![Fotografía de la zona en cuestión](media/canuto_peña_jaen.jpg)

El boletín que se precisaría sería algo parecido a lo siguiente:

![Boletín de aemet](media/ficha_seguridad.jpg)

## ¿Por que me implica personalmente?
Soy y siempre he sido un gran aficionado a todo tipo de deportes de montaña y siempre los he prácticado habiendome topado con el problema que el cliente describe a cerca de ellos en numerosas ocasiones e implicandome por tanto personalmente en la resolución del mismo.

## ¿Cómo se obtienen los datos?
Para la obtención de los datos, trataremos de construir una representación del estado de la montaña a partir de los datos meteorológicos actuales y pasados obtenidos periodicamente de estaciones cercanas a la montaña, cobertura de nieve, historico de precipitación y reportes humanos.

He reunido las siguientes fuentes:

- [AEMET](docs/datosEjemplo.txt) -> Mediante la API _OpenData_ de _AEMET_ se pueden obtener datos meteorológicos de los muicipios mas cercanos y estaciones de manera periódica, estos son los datos de Torres, el municipio que más nos interesa.

- [Copernicus](https://land.copernicus.eu/en/products/snow/snow-cover-extent-europe-v1-0-500m) -> [Fotografía](media/sierra_nevada_26_06.png) de alta resolución por satelite de Copernicus de la capa de nieve y [API estadística.](https://documentation.dataspace.copernicus.eu/APIs/SentinelHub/Statistical.html)

- [IGN / CING](https://centrodedescargas.cnig.es/CentroDescargas/buscar-mapa) -> Para obtener mapa con elevada resolución de la zona.

- [Junta de Andalucía](https://www.juntadeandalucia.es/medioambiente/portal/web/ventanadelvisitante/detalle-buscador-mapa/-/asset_publisher/Jlbxh2qB3NwR/content/subida-a-pico-m%C3%A1gina-y-miramundos) -> Aqui se obtiene una versión en GML de las posibles rutas.

- [Wikiloc](https://es.wikiloc.com/rutas-senderismo/mata-bejid-torres-18668294) -> Scrapping para en caso de haber rutas recientes, obtener información adicional de rutas realizadas por personas.

## ¿Donde está la logica de negocio?
Se plantea realizar una ficha de seguridad especifica para Peña Jaén, que detalle a partir de los datos obtenidos de estaciones cercanas, las temperaturas y condiciones esperadas. Se realizarian calculos a partir de los datos de temperatura y humedad para obtener las condiciones de temperatura y humedad arriba en la montaña, y se añadirá la última foto disponible de satelite junto con una descripción del posible estado de la nieve en base a las condiciones de los últimos dias y una recomendación de otro dia de la semana que tenga mejores condiciones de esa semana. De manera adicional, en caso de existir, se añadiran reportes recientes de personas reales que hicieron la ruta.

## Doccumentos de interes

- [user journey](docs/user_journey.md)
- [personas](docs/personas.md)
- [milestones](docs/milestones.md)
- [user stories](docs/user_stories.md)

## Configuración adicional
Puede verse en detalle la configuración adicional de este proyecto en: [Ver detalles de configuración](configuracion.md)

## Automatización

Con el objetivo de autmoatizar procesos de manera útil dentro del proyecto de AlpinismoHoy, se ha llevado a cabo la comparativa entre cuatro gestores de tareas diferentes:
    - GNU Make.
    - Task.
    - Just.
    - Mage.

### Criterios.

Se compararan las herramientas seleccionadas en varios campos diferentes:
    - Tiempo de ejecución.
    - Tiempo de instalación.
    - Tamaño del ejecutable.
    - Complejidad de configuración.
    - Requisitos de instalación.
    - Detección de errores sintácticos.
    - Propagación del error.

Sobretodo se tendrán en cuenta el tiempo de ejecución e instalación.

### Tareas automatizadas por los Task manager.

Se automatizarán la comprobación de la sintaxis, las dependencias, chequeo de errores comunes, compilación y tests.

### Herramienta para benchmark del rendimiento de cada opción.

Se usará hyperfine.

#### Instalación de hyperfine.

```bash
sudo apt update
sudo apt install -y hyperfine time
```
### Instalación de los task managers.

Los instalaremos midiendo su tiempo de instalación, aunque no es una medida relevante por que todos son muy parecidos y bajos.

#### GNU Make.
```bash
sudo -v
/usr/bin/time -p sudo apt install -y make
```
#### Task

Un gestor de tareas escrito en Go que permite automatizar comandos mediante un yaml.

A partir de go:
```bash
/usr/bin/time -p go install github.com/go-task/task/v3/cmd/task@latest

#Luego añadimos el directorio de ejecutables de go al path de nuestra terminal:
export PATH="$PATH:$(go env GOPATH)/bin"

task --version
```

#### Just

Un gestor de comandos escrito en rust, está inspirado en Make.

```bash
/usr/bin/time -p sudo apt install -y just
just --version
```

#### Mage

Es otro gestor de tareas escrito en Go, que permite definir las tareas usando als funciones de Go.

```bash
/usr/bin/time -p go install github.com/magefile/mage@latest

#Añadir los ejecutables de Go al PATH:
export PATH="$PATH:$(go env GOPATH)/bin"

mage -version
```

### Resultados de la comparación

Tras realizar las pruebas con los cuatro gestores de tareas, se han obtenido los siguientes resultados:

#### Tiempo de ejecución

Para medir el rendimiento se ha utilizado Hyperfine, realizando 30 ejecuciones de las tarea `check` y `verify` y 5 ejecuciones previas de calentamiento por cada herramienta.

GNU Make ha obtenido el menor tiempo medio de ejecución en `check` (1,631 segundos), seguido de Just (1,654 segundos). La diferencia entre ambos es prácticamente despreciable. Por otro lado, Task y Mage presentan tiempos de ejecución considerablemente superiores, de 3,544 y 5,420 segundos respectivamente.

En el caso de `verify` ha sido Just.

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `make check` | 1.631 ± 0.194 | 1.407 | 2.061 | 1.00 |
| `task check` | 3.544 ± 0.763 | 2.969 | 6.191 | 2.17 ± 0.53 |
| `just check` | 1.654 ± 0.151 | 1.430 | 2.214 | 1.01 ± 0.15 |
| `mage check` | 5.420 ± 0.305 | 4.863 | 6.079 | 3.32 ± 0.44 |

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `make verify` | 8.374 ± 0.995 | 6.927 | 10.974 | 1.13 ± 0.14 |
| `task verify` | 9.331 ± 0.508 | 8.724 | 10.916 | 1.26 ± 0.08 |
| `just verify` | 7.435 ± 0.263 | 7.074 | 8.121 | 1.00 |
| `mage verify` | 11.981 ± 0.896 | 10.786 | 14.302 | 1.61 ± 0.13 |

[Captura de los resultados](docs/capturas/benchmark-check.png)

#### Tamaño del ejecutable

Se ha comparado el tamaño de los ejecutables de cada herramienta, ya que interesa reducir el espacio ocupado por las dependencias del proyecto, especialmente de cara al futuro uso de contenedores.

Make tiene el ejecutable más pequeño de todos. 

[Tamaños de los ejecutables](docs/capturas/tamano.png)

#### Líneas de configuración

Se ha comparado el número de líneas no vacías necesarias para implementar las mismas tareas en los cuatro gestores.

Just y make ganan con resultados muy parecidos (11 y 12).

Just permite definir las tareas de forma sencilla y concisa, sin necesidad de utilizar declaraciones adicionales como `.PHONY` en Make. Por otro lado, Task necesita una estructura YAML y Mage requiere definir las tareas mediante funciones de Go.

#### Gestión de errores

Se ha introducido un error sintáctico en un archivo Go para comprobar que los gestores son capaces de detectar y comunicar los errores producidos durante la ejecución de la tarea `check`.

### Elección del gestor de tareas

Finalmente, se ha decidido escoger **make** como gestor de tareas para AlpinismoHoy. Aunque just presenta un tiempo de ejecución ligeramente inferior, la diferencia es mínima y make permite definir las tareas mediante una sintaxis sencilla y con un ejecutable más pequeño que es apropiado para las necesidades del proyecto..

Ejecuta `make check` para comprobación sintáctica o `make verify` para ejecutar todas las comprobaciones acutomaticas descritas.