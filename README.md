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

Para automatizar las tareas de AlpinismoHoy se han comparado cuatro gestores de tareas.

- [GNU Make](Makefile)
- [Task](Taskfile.yml)
- [Just](justfile)
- [Tusk](tusk.yml)

### Criterios

Se han tenido en cuenta los siguientes aspectos.

- Tiempo de ejecución de `check` y `verify`.
- Requisitos y tiempo de instalación.
- Tamaño del ejecutable.
- Número de líneas de configuración necesarias para definir las tareas.
- Propagación de los errores de sintaxis detectados por `gofmt`.

### Tareas automatizadas por los gestores

La tarea `check` comprueba la sintaxis de los ficheros Go. Para comprobar el proyecto completo, `verify` ejecuta en orden `check`, `build`, `vet`, `test` y `deps`. Así se comprueban también la compilación, los errores habituales de Go, los tests y las dependencias del módulo.

### Instalación de Hyperfine

Se ha utilizado Hyperfine para medir los tiempos de ejecución y `time` para cronometrar la instalación de Tusk.

```bash
sudo apt update
sudo apt install -y hyperfine time
```

### Instalación de los gestores de tareas

GNU Make, Task y Just ya estaban instalados en el equipo, por lo que solo se ha medido el tiempo de instalación de Tusk.

#### GNU Make

```bash
sudo -v
/usr/bin/time -p sudo apt install -y make
make --version
```

#### Task

Task es un gestor de tareas escrito en Go que permite automatizar comandos mediante un fichero YAML. Se puede instalar con Go.

```bash
/usr/bin/time -p go install github.com/go-task/task/v3/cmd/task@v3.55.0

# Añadimos el directorio de ejecutables de Go al PATH
export PATH="$PATH:$(go env GOPATH)/bin"

task --version
```

#### Just

Just es un gestor de comandos escrito en Rust e inspirado en Make.

```bash
/usr/bin/time -p sudo apt install -y just
just --version
```

#### Tusk

[Tusk](https://github.com/rliebz/tusk) es un gestor de tareas escrito en Go. Se ha incluido en la comparativa porque permite instalarlo con el propio Go del proyecto y reutilizar las tareas definidas en un fichero YAML.

En [tusk.yml](tusk.yml) cada tarea tiene un apartado `run` con el comando que ejecuta. En el caso de `verify`, se hace referencia a cada tarea con `task` para ejecutarlas en orden y parar si alguna falla.

```bash
/usr/bin/time -p go install github.com/rliebz/tusk@v0.8.1

# Añadimos el directorio de ejecutables de Go al PATH
export PATH="$PATH:$(go env GOPATH)/bin"

tusk --version
```

La instalación de Tusk tardó 26,98 segundos. Desde la raíz del proyecto se pueden ejecutar las dos tareas de la comparativa.

```bash
tusk check
tusk verify
```

### Resultados de la comparación

Las pruebas se han realizado desde la raíz de AlpinismoHoy en Ubuntu 24.04.3 LTS sobre WSL 2, con Go 1.27.4, Hyperfine 1.18.0, GNU Make 4.3, Task 3.55.0, Just 1.21.0 y Tusk 0.8.1.

En este equipo Go y Task están instalados mediante Snap. Para medir directamente los ejecutables se han añadido sus directorios al principio del `PATH` de la terminal.

```bash
export PATH="/snap/go/current/bin:/snap/task/current:$PATH:$(go env GOPATH)/bin"
```

#### Tiempo de ejecución

Se han realizado 5 ejecuciones de calentamiento y 30 mediciones por cada tarea y gestor con Hyperfine.

```bash
hyperfine --warmup 5 --runs 30 --export-markdown docs/benchmark-check.md \
  'make check' 'task check' 'just check' 'tusk check'

hyperfine --warmup 5 --runs 30 --export-markdown docs/benchmark-verify.md \
  'make verify' 'task verify' 'just verify' 'tusk verify'
```

En `check`, Just ha obtenido el menor tiempo medio (1,055 s), seguido de Make (1,211 s), Tusk (1,292 s) y Task (2,643 s). Hyperfine ha detectado valores atípicos en las ejecuciones de Make, con un máximo de 2,176 s.

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `make check` | 1.211 ± 0.283 | 1.041 | 2.176 | 1.15 ± 0.28 |
| `task check` | 2.643 ± 0.189 | 2.436 | 3.114 | 2.51 ± 0.24 |
| `just check` | 1.055 ± 0.066 | 0.971 | 1.269 | 1.00 |
| `tusk check` | 1.292 ± 0.071 | 1.224 | 1.622 | 1.22 ± 0.10 |

[Captura de `check`](docs/capturas/benchmark-check.png) · [Tabla de Hyperfine](docs/benchmark-check.md)

En `verify`, Just ha obtenido una media de 5,818 s, seguido de Make (5,891 s), Tusk (6,190 s) y Task (6,658 s). La diferencia entre Just y Make es de 0,073 s, inferior a la desviación típica de ambos. Hyperfine ha señalado valores atípicos en Just, con una ejecución de hasta 12,114 s.

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `make verify` | 5.891 ± 1.011 | 4.801 | 8.836 | 1.01 ± 0.36 |
| `task verify` | 6.658 ± 0.633 | 6.115 | 8.955 | 1.14 ± 0.37 |
| `just verify` | 5.818 ± 1.780 | 4.609 | 12.114 | 1.00 |
| `tusk verify` | 6.190 ± 0.789 | 5.317 | 9.023 | 1.06 ± 0.35 |

[Captura de `verify`](docs/capturas/benchmark-verify.png) · [Tabla de Hyperfine](docs/benchmark-verify.md)

#### Tamaño del ejecutable

Se ha comparado el tamaño de los ejecutables de cada herramienta, ya que interesa reducir el espacio ocupado por las dependencias del proyecto, especialmente de cara al futuro uso de contenedores.

Se ha localizado cada ejecutable con `command -v` y se ha medido su tamaño en bytes con `stat`. Make tiene el ejecutable más pequeño (259.808 bytes), seguido de Just (3.639.904), Tusk (8.200.075) y Task (57.192.608).

```bash
for gestor in make task just tusk; do
  ejecutable=$(command -v "$gestor")
  stat -Lc '%s bytes  %n' "$ejecutable"
  du -hL "$ejecutable"
done
```

[Tamaños de los ejecutables](docs/capturas/tamano.png)

#### Líneas de configuración

Se ha comparado el número de líneas no vacías necesarias para implementar las mismas tareas en los cuatro gestores.

```bash
grep -c '[^[:space:]]' Makefile Taskfile.yml justfile tusk.yml
```

Just necesita 11 líneas, Make 17, Tusk 18 y Task 27. En Make se incluyen la declaración `.PHONY` y la selección del dispositivo de salida según el sistema operativo. Tusk y Task utilizan YAML. Para cada tarea sencilla Tusk permite escribir el comando en la misma línea que `run`, mientras que en Task se ha definido una lista de comandos bajo `cmds`.

[Recuento de líneas de configuración](docs/capturas/lineas.png)

#### Gestión de errores

En un directorio temporal se han copiado los cuatro ficheros de tareas y se ha creado un fichero `ejemplo.go` con una declaración de función incompleta en la segunda línea. Al ejecutar `check` con cada gestor, los cuatro han mostrado el error que señala `gofmt` en esa línea.

Se ha comprobado el código de salida con `$?` después de cada ejecución. Make, Just y Tusk han devuelto 2. Task ha mostrado el código 2 de `gofmt` y ha devuelto 201. En los cuatro casos se puede detectar el fallo desde la terminal.

[Prueba con un error de sintaxis](docs/capturas/errores.png)

### Elección del gestor de tareas

Se ha escogido **GNU Make** para AlpinismoHoy. Just ha obtenido las medias más bajas, pero la diferencia con Make al ejecutar todas las comprobaciones ha sido de 0,073 s. Para la automatizavción se ha dado más peso al tamaño del ejecutable. El de Make ocupa 259.808 bytes, unas 14 veces menos que el de Just.

Ejecuta `make check` para comprobar la sintaxis o `make verify` para ejecutar todas las comprobaciones automáticas descritas.
