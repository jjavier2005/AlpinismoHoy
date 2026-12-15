# Elección del gestor de tareas de AlpinismoHoy

Para automatizar las tareas de AlpinismoHoy se han comparado cuatro gestores de tareas con las configuraciones del commit `d4e8165`.

- [GNU Make](https://github.com/jjavier2005/AlpinismoHoy/blob/d4e81659ceb9f7dc1eaa04faa0e438d6ee12c9e6/Makefile)
- [Task](https://github.com/jjavier2005/AlpinismoHoy/blob/d4e81659ceb9f7dc1eaa04faa0e438d6ee12c9e6/Taskfile.yml)
- [Just](https://github.com/jjavier2005/AlpinismoHoy/blob/d4e81659ceb9f7dc1eaa04faa0e438d6ee12c9e6/justfile)
- [Tusk](https://github.com/jjavier2005/AlpinismoHoy/blob/d4e81659ceb9f7dc1eaa04faa0e438d6ee12c9e6/tusk.yml)

## Criterios

Se han tenido en cuenta los siguientes aspectos.

- Tiempo de ejecución de `check`.
- Requisitos y tiempo de instalación.
- Tamaño del ejecutable.
- Número de líneas de configuración necesarias para definir las tareas.
- Propagación de los errores de sintaxis detectados por `gofmt`.

## Tareas automatizadas por los gestores

La tarea `check` comprueba la sintaxis de los ficheros Go. Para comprobar el proyecto completo, existen también `check`, `build`, `vet` y `test`. Así se comprueban también la compilación, los errores habituales de Go y los tests .

Al compilar o ejecutar los tests, Go descarga los módulos externos que necesita si faltan en la caché. AlpinismoHoy usa la biblioteca estándar y actualmente no declara dependencias externas.

## Instalación de Hyperfine

Se ha utilizado Hyperfine para medir los tiempos de ejecución y `time` para cronometrar la instalación de Tusk.

```bash
sudo apt update
sudo apt install -y hyperfine time
```

## Instalación de los gestores de tareas

GNU Make, Task y Just ya estaban instalados en el equipo, por lo que solo se ha medido el tiempo de instalación de Tusk.

### GNU Make

```bash
sudo -v
/usr/bin/time -p sudo apt install -y make
make --version
```

### Task

Task es un gestor de tareas escrito en Go que permite automatizar comandos mediante un fichero YAML. Se puede instalar con Go.

```bash
/usr/bin/time -p go install github.com/go-task/task/v3/cmd/task@v3.55.0

# Añadimos el directorio de ejecutables de Go al PATH
export PATH="$PATH:$(go env GOPATH)/bin"

task --version
```

### Just

Just es un gestor de comandos escrito en Rust e inspirado en Make.

```bash
/usr/bin/time -p sudo apt install -y just
just --version
```

### Tusk

[Tusk](https://github.com/rliebz/tusk) es un gestor de tareas escrito en Go. Se ha incluido en la comparativa porque permite instalarlo con el propio Go del proyecto y reutilizar las tareas definidas en un fichero YAML.

En `tusk.yml` cada tarea tiene un apartado `run` con el comando que ejecuta. 

```bash
/usr/bin/time -p go install github.com/rliebz/tusk@v0.8.1

# Añadimos el directorio de ejecutables de Go al PATH
export PATH="$PATH:$(go env GOPATH)/bin"

tusk --version
```

La instalación de Tusk tardó 26,98 segundos. Desde la raíz de la copia de trabajo de la comparativa se pueden ejecutar las dos tareas.

```bash
tusk check
```

## Resultados de la comparación

Las pruebas se han realizado desde la raíz de AlpinismoHoy en Ubuntu 24.04.3 LTS sobre WSL 2, con Go 1.27.4, Hyperfine 1.18.0, GNU Make 4.3, Task 3.55.0, Just 1.21.0 y Tusk 0.8.1.

En este equipo Go y Task están instalados mediante Snap. Para medir directamente los ejecutables se han añadido sus directorios al principio del `PATH` de la terminal.

```bash
export PATH="/snap/go/current/bin:/snap/task/current:$PATH:$(go env GOPATH)/bin"
```

### Tiempo de ejecución

Se han realizado 5 ejecuciones de calentamiento y 30 mediciones por cada tarea y gestor con Hyperfine.

```bash
hyperfine --warmup 5 --runs 30 --export-markdown "/tmp/benchmark-check.md" \
  'make check' 'task check' 'just check' 'tusk check'
```

En `check`, Just ha obtenido el menor tiempo medio (1,055 s), seguido de Make (1,211 s), Tusk (1,292 s) y Task (2,643 s). Hyperfine ha detectado valores atípicos en las ejecuciones de Make, con un máximo de 2,176 s, no es relevante.

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `make check` | 1.211 ± 0.283 | 1.041 | 2.176 | 1.15 ± 0.28 |
| `task check` | 2.643 ± 0.189 | 2.436 | 3.114 | 2.51 ± 0.24 |
| `just check` | 1.055 ± 0.066 | 0.971 | 1.269 | 1.00 |
| `tusk check` | 1.292 ± 0.071 | 1.224 | 1.622 | 1.22 ± 0.10 |

[Captura de `check`](capturas/benchmark-check.png)

### Tamaño del ejecutable

Se ha comparado el tamaño de los ejecutables de cada herramienta, ya que interesa reducir el espacio ocupado por las dependencias del proyecto, especialmente de cara al futuro uso de contenedores.

Se ha localizado cada ejecutable con `command -v` y se ha medido su tamaño en bytes con `stat`. Make tiene el ejecutable más pequeño (259.808 bytes), seguido de Just (3.639.904), Tusk (8.200.075) y Task (57.192.608).

```bash
for gestor in make task just tusk; do
  ejecutable=$(command -v "$gestor")
  stat -Lc '%s bytes  %n' "$ejecutable"
  du -hL "$ejecutable"
done
```

[Tamaños de los ejecutables](capturas/tamano.png)

### Líneas de configuración

Se ha comparado el número de líneas no vacías necesarias para implementar las mismas tareas en los cuatro gestores.

```bash
grep -c '[^[:space:]]' Makefile Taskfile.yml justfile tusk.yml
```

Just necesita 11 líneas, Make 17, Tusk 18 y Task 27. En Make se incluyen la declaración `.PHONY` y la selección del dispositivo de salida según el sistema operativo. Tusk y Task utilizan YAML. Para cada tarea sencilla Tusk permite escribir el comando en la misma línea que `run`, mientras que en Task se ha definido una lista de comandos bajo `cmds`.

[Recuento de líneas de configuración](capturas/lineas.png)

### Gestión de errores

En un directorio temporal se han copiado los cuatro ficheros de tareas y se ha creado un fichero `ejemplo.go` con una declaración de función incompleta en la segunda línea. Al ejecutar `check` con cada gestor, los cuatro han mostrado el error que señala `gofmt` en esa línea.

Se ha comprobado el código de salida con `$?` después de cada ejecución. Make, Just y Tusk han devuelto 2. Task ha mostrado el código 2 de `gofmt` y ha devuelto 201. En los cuatro casos se puede detectar el fallo desde la terminal.

[Prueba con un error de sintaxis](capturas/errores.png)

## Elección del gestor de tareas

Se ha escogido **GNU Make** para AlpinismoHoy. Just ha obtenido las medias más bajas, pero la diferencia con Make al ejecutar todas las comprobaciones ha sido de 0,073 s. Para la automatización se ha dado más peso al tamaño del ejecutable. El de Make ocupa 259.808 bytes, unas 14 veces menos que el de Just.
