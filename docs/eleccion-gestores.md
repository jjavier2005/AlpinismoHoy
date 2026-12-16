# Elección de los gestores de tareas y dependencias de AlpinismoHoy.

## Gestor de dependencias.

Go ya incorpora de base su porpio gestor de dependencias, este trabaja con `go.mod` y `go.sum`. Dicho gestor de dependencias las cubre con la propia instalación. En caso de que AlpinismoHoy crezca `Go modules` cubre las necesidades, por lo que será el usado.


## Gestor de tareas.

Para automatizar las tareas de AlpinismoHoy se han comparado cuatro gestores de tareas.

- [GNU Make](https://github.com/jjavier2005/AlpinismoHoy/blob/d4e81659ceb9f7dc1eaa04faa0e438d6ee12c9e6/Makefile)
- [Task](https://github.com/jjavier2005/AlpinismoHoy/blob/d4e81659ceb9f7dc1eaa04faa0e438d6ee12c9e6/Taskfile.yml)
- [Just](https://github.com/jjavier2005/AlpinismoHoy/blob/d4e81659ceb9f7dc1eaa04faa0e438d6ee12c9e6/justfile)
- [Tusk](https://github.com/jjavier2005/AlpinismoHoy/blob/d4e81659ceb9f7dc1eaa04faa0e438d6ee12c9e6/tusk.yml)

## Criterios

El criterio principal es el tiempo de instalación del gestor en un entorno nuevo, pues esta será la tarea que se realizará en objetivos posteriores. También se tienen en cuenta los requisitos de instalación y el tiempo de ejecución de `check`.

## Tareas automatizadas por los gestores

La tarea `check` comprueba la sintaxis de los ficheros Go. Para comprobar el proyecto completo, existen también `check`, `build` y `test`. Con ellos podemos ejecutar testes y compilar el código.

Al compilar o ejecutar los tests, el ya mencionado `Go modules` descarga los módulos externos que necesita si faltan en la caché. AlpinismoHoy usa la biblioteca estándar y actualmente no declara dependencias externas.

## Instalación de Hyperfine

Se ha utilizado Hyperfine 1.18.0, disponible en el entorno de pruebas, para medir tanto la instalación de los gestores como la ejecución de `check`.

## Instalación de los gestores de tareas

Se ha medido el tiempo de descargar el paquete, extraerlo y dejar el binario en `bin/`. Las pruebas se hicieron en Ubuntu 24.04.3 LTS sobre WSL 2 (x86-64), con un usuario sin privilegios. Hyperfine realizó cinco instalaciones por gestor. Cada una descargó un paquete nuevo y lo extrajo en un directorio temporal distinto. Por tanto, las cifras incluyen la red y pueden variar según la conexión y el servidor de descarga.

Se usaron versiones precompiladas para poder instalar los cuatro gestores sin compilar desde el código fuente. GNU Make se extrajo del paquete de Ubuntu con `dpkg-deb`. Task, Just y Tusk se extrajeron de sus archivos de publicación con `tar`. Los requisitos de este procedimiento son Bash, `curl`, `dpkg-deb`, `tar` y Hyperfine.

```bash
export directorio_pruebas
directorio_pruebas=$(mktemp -d)

instalar_gestor() (
  set -e
  gestor=$1
  url=$2
  instalacion=$(mktemp -d "$directorio_pruebas/instalacion.XXXXXX")
  cd "$instalacion"
  mkdir bin
  curl --fail --location --silent --show-error \
    --connect-timeout 12 --max-time 60 "$url" -o paquete

  if [ "$gestor" = make ]; then
    dpkg-deb -x paquete extraido
    cp extraido/usr/bin/make bin/make
  else
    tar -xzf paquete "$gestor"
    mv "$gestor" "bin/$gestor"
  fi
)
export -f instalar_gestor

make_url='https://archive.ubuntu.com/ubuntu/pool/main/m/make-dfsg/make_4.3-4.1build2_amd64.deb'
task_url='https://github.com/go-task/task/releases/download/v3.55.0/task_linux_amd64.tar.gz'
just_url='https://github.com/casey/just/releases/download/1.21.0/just-1.21.0-x86_64-unknown-linux-musl.tar.gz'
tusk_url='https://github.com/rliebz/tusk/releases/download/v0.8.1/tusk_0.8.1_linux_amd64.tar.gz'

hyperfine --shell bash --runs 5 \
  -n 'GNU Make 4.3' "instalar_gestor make '$make_url'" \
  -n 'Task 3.55.0' "instalar_gestor task '$task_url'" \
  -n 'Just 1.21.0' "instalar_gestor just '$just_url'" \
  -n 'Tusk 0.8.1' "instalar_gestor tusk '$tusk_url'"
```

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `GNU Make 4.3` | 891.4 ± 269.4 | 656.2 | 1311.3 | 1.00 |
| `Task 3.55.0` | 6403.1 ± 655.6 | 5602.9 | 7042.3 | 7.18 ± 2.29 |
| `Just 1.21.0` | 2360.2 ± 1230.9 | 1475.1 | 4339.4 | 2.65 ± 1.60 |
| `Tusk 0.8.1` | 1464.5 ± 226.9 | 1158.4 | 1790.1 | 1.64 ± 0.56 |

[Salida de Hyperfine para la instalación](capturas/benchmark-instalacion.png)

## Tiempo de ejecución de `check`

Las mediciones de `check` se hicieron en una tanda anterior desde la raíz de AlpinismoHoy, con las configuraciones enlazadas al inicio del documento. El entorno fue Ubuntu 24.04.3 LTS sobre WSL 2, con Go 1.27.4, Hyperfine 1.18.0, GNU Make 4.3, Task 3.55.0, Just 1.21.0 y Tusk 0.8.1.

En este equipo Go y Task están instalados mediante Snap. Para medir directamente los ejecutables se han añadido sus directorios al principio del `PATH` de la terminal.

```bash
export PATH="/snap/go/current/bin:/snap/task/current:$PATH:$(go env GOPATH)/bin"
```

Se han realizado cinco ejecuciones de calentamiento y 30 mediciones de `check` por gestor con Hyperfine.

```bash
hyperfine --warmup 5 --runs 30 --export-markdown "/tmp/benchmark-check.md" \
  'make check' 'task check' 'just check' 'tusk check'
```

En `check`, Just ha obtenido el menor tiempo medio (1,055 s), seguido de Make (1,211 s), Tusk (1,292 s) y Task (2,643 s). Hyperfine ha detectado valores atípicos en las ejecuciones de Make, con un máximo de 2,176 s. La tabla incluye todas las mediciones.

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `make check` | 1.211 ± 0.283 | 1.041 | 2.176 | 1.15 ± 0.28 |
| `task check` | 2.643 ± 0.189 | 2.436 | 3.114 | 2.51 ± 0.24 |
| `just check` | 1.055 ± 0.066 | 0.971 | 1.269 | 1.00 |
| `tusk check` | 1.292 ± 0.071 | 1.224 | 1.622 | 1.22 ± 0.10 |

[Captura de `check`](capturas/benchmark-check.png)

## Elección del gestor de tareas

Se ha escogido **GNU Make** para AlpinismoHoy porque obtuvo la menor media en el criterio principal, la instalación, con 891,4 ms. En la ejecución de `check`, Make quedó segundo, a 0,156 s de Just. En este proyecto se da más peso a preparar el entorno que a esa diferencia de tiempo al comprobar la sintaxis, que es despreciable.
