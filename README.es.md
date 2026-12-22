<div align="center">

<img src="apps/desktop/app-icon.svg" alt="Open AMPP" width="128" height="128">

# Open AMPP

**Apache + MariaDB o MySQL + PHP para desarrollo local, sin complicaciones.**<br>
Varias versiones de cada herramienta, una app de escritorio amigable y el mismo flujo en Windows, macOS y Linux.

[English](README.md) · **Español**

[![CI](https://github.com/Jmzp/open-ampp/actions/workflows/ci.yml/badge.svg)](https://github.com/Jmzp/open-ampp/actions/workflows/ci.yml)
[![Binarios](https://github.com/Jmzp/open-ampp/actions/workflows/binaries.yml/badge.svg)](https://github.com/Jmzp/open-ampp/actions/workflows/binaries.yml)
![Plataformas](https://img.shields.io/badge/plataformas-Windows%20·%20macOS%20·%20Linux-6366f1)
![Hecho con](https://img.shields.io/badge/hecho%20con-Tauri%202%20·%20Rust%20·%20React-7c3aed)

<br><br>
<img src="docs/open-ampp-tour.gif" alt="Open AMPP: panel, versiones, ajustes de PHP y herramientas" width="820">

</div>

---

## ✨ ¿Qué es?

Open AMPP es una alternativa moderna a XAMPP / MAMP / LAMPP. Abres la app, eliges qué versiones quieres y con un clic tienes un servidor web con PHP y una base de datos (MariaDB o MySQL) funcionando en tu máquina.

- 🧩 **Multiversión**: instala PHP 8.2, 8.3, 8.4, 8.5 y 8.6 (y varias versiones de MariaDB, o MySQL 8.4) lado a lado y cambia entre ellas cuando quieras. En Windows también están PHP 7.2 y 7.4 para proyectos antiguos.
- 🌐 **Proyectos**: sirve cualquier carpeta en su propio dominio `*.localhost`, cada una con su versión de PHP y HTTPS opcional, sin editar el archivo hosts.
- 🐘 **PHP al estilo XAMPP**: el `php.ini` por defecto es el de XAMPP, con sus extensiones (`mysqli`, `pdo_mysql`, `mbstring`, `curl`, `openssl`…) más `intl`, `gd`, `zip`, `sodium` y `opcache`.
- 🐬 **MariaDB o MySQL**: MySQL 8.4 LTS está disponible como alternativa a MariaDB. Usan el mismo puerto, así que funciona una a la vez: al activar una versión de una, pasa a ser la base de datos en uso, y cada una guarda sus propias bases de datos.
- 🗄️ **phpMyAdmin y Composer** a un clic, ya conectados a las versiones activas.
- 📦 **Nada que instalar en el sistema**: la app descarga sus propios binarios portables, verificados con SHA-256, dentro de su carpeta de datos. No toca Homebrew, `apt` ni el registro de Windows.
- 🖥️ **Interfaz clara** en español e inglés (sigue el idioma de tu sistema): estado de los servicios en vivo, iniciar/detener, logs, gestor de versiones, editor de `php.ini` e icono en la bandeja.
- ⌨️ **Comando `ampp`** para la terminal, además de los atajos `php`, `composer` y `mysql`/`mariadb` que usan siempre las versiones activas.
- 🛡️ **Seguro por defecto**: los servicios escuchan solo en `127.0.0.1`, en puertos sin privilegios (8080, 3306, 90xx).
- 🧹 **Apagado limpio**: al salir de la app se detiene todo lo que inició; MariaDB y MySQL siempre se apagan de forma ordenada.
- 🔒 **Parches de seguridad sin esperar**: las nuevas versiones de PHP se compilan solas cada día; la app recibe el catálogo actualizado y te ofrece **Actualizar a …** para las versiones que tengas instaladas.
- 🔄 **Actualizaciones automáticas** de la propia app mediante versiones firmadas.

## 🧭 Plataformas y versiones

| | Windows x64 | macOS (Intel / Apple Silicon) | Linux (x64 / arm64) |
|---|:---:|:---:|:---:|
| **PHP** 8.2 · 8.3 · 8.4 · 8.5 · 8.6 | ✅ | ✅ | ✅ |
| **PHP 7** 7.2 · 7.4 (antiguas, sin soporte) | ✅ | — | — |
| **MariaDB** 10.11 · 11.4 · 11.8 · 12.3 (LTS) | ✅ | ✅ | ✅ |
| **MySQL** 8.4 (LTS), en lugar de MariaDB | ✅ | solo Apple Silicon ¹ | ✅ |
| **Apache** 2.4 | ✅ | ✅ | ✅ |
| **phpMyAdmin** · **Composer** | ✅ | ✅ | ✅ |

¹ Oracle publica MySQL 8.4 solo para Apple Silicon. En un Mac Intel funciona `brew install mysql@8.4`: Open AMPP lo detecta.

> [!IMPORTANT]
> **Requisito en Windows: Microsoft Visual C++ Redistributable (x64).** En Windows se usan los binarios oficiales (php.net, mariadb.org, Apache Lounge), que dependen de él. La mayoría de los equipos ya lo tienen; si no, Open AMPP te avisa al iniciar los servicios.
>
> **[Descargar vc_redist.x64.exe](https://aka.ms/vc14/vc_redist.x64.exe)** (enlace directo de Microsoft) · [más información](https://learn.microsoft.com/es-es/cpp/windows/latest-supported-vc-redist)

> En macOS y Linux, donde no existen builds portables oficiales, Open AMPP publica los suyos (ver [Binarios propios](#-binarios-propios)). En Linux funcionan en cualquier distro con glibc ≥ 2.28 (Ubuntu 20.04+, Debian 10+, RHEL/Alma/Rocky 8+, Fedora, Arch…); PHP es totalmente estático.
>
> **Estado de las pruebas:** el stack completo (Apache, PHP, MariaDB y phpMyAdmin) está probado de punta a punta en macOS (Apple Silicon), Linux arm64 (Ubuntu 24.04) y Windows 11 x64. Las variantes x64 de macOS y Linux se compilan en CI pero aún no se han probado en máquinas reales: si las usas, [cuéntanos cómo te va](https://github.com/Jmzp/open-ampp/issues).

## 🚀 Empezar

### Instaladores

**Última versión: [v0.4.0](https://github.com/Jmzp/open-ampp/releases/tag/v0.4.0)**. Elige tu sistema y haz clic para descargar:

| Sistema | Descarga |
|---|---|
| 🍎 **macOS** Apple Silicon (M1/M2/M3/M4) | [Open.AMPP_0.4.0_aarch64.dmg](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP_0.4.0_aarch64.dmg) |
| 🍎 **macOS** Intel | [Open.AMPP_0.4.0_x64.dmg](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP_0.4.0_x64.dmg) |
| 🪟 **Windows** x64 (instalador) | [Open.AMPP_0.4.0_x64-setup.exe](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP_0.4.0_x64-setup.exe) · o [`.msi`](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP_0.4.0_x64_en-US.msi) |
| 🐧 **Linux** x64 · Ubuntu / Debian | [Open.AMPP_0.4.0_amd64.deb](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP_0.4.0_amd64.deb) |
| 🐧 **Linux** x64 · Fedora / RHEL | [Open.AMPP-0.4.0-1.x86_64.rpm](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP-0.4.0-1.x86_64.rpm) |
| 🐧 **Linux** x64 · cualquier distro | [Open.AMPP_0.4.0_amd64.AppImage](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP_0.4.0_amd64.AppImage) |
| 🐧 **Linux** arm64 · Ubuntu / Debian | [Open.AMPP_0.4.0_arm64.deb](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP_0.4.0_arm64.deb) |
| 🐧 **Linux** arm64 · Fedora / RHEL | [Open.AMPP-0.4.0-1.aarch64.rpm](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP-0.4.0-1.aarch64.rpm) |
| 🐧 **Linux** arm64 · cualquier distro | [Open.AMPP_0.4.0_aarch64.AppImage](https://github.com/Jmzp/open-ampp/releases/download/v0.4.0/Open.AMPP_0.4.0_aarch64.AppImage) |

> ¿No sabes qué Mac tienes? Menú Apple → **Acerca de este Mac**: "Apple M…" es Apple Silicon, "Intel" es Intel.
>
> Los demás archivos de un release (`.sig`, `.app.tar.gz`, `latest.json`) los usa el actualizador automático; no los necesitas. Las versiones anteriores están en [Releases](https://github.com/Jmzp/open-ampp/releases).

> Mientras los builds no estén firmados con un Developer ID de Apple, macOS pide confirmación la primera vez: clic derecho sobre la app → **Abrir**.

### Desde el código

**Requisitos:** [Rust](https://rustup.rs) estable, [Node.js](https://nodejs.org) 22 y las [dependencias de Tauri](https://tauri.app/start/prerequisites/) de tu sistema.

```sh
git clone https://github.com/Jmzp/open-ampp.git
cd open-ampp/apps/desktop
npm install
npm run tauri dev
```

### Primeros pasos

1. **Versiones** → instala una versión de PHP, Apache y MariaDB (o MySQL en lugar de MariaDB).
2. **Panel** → **Iniciar todo**.
3. Abre **http://localhost:8080**: verás la página de bienvenida servida por PHP.
4. Opcional: **Herramientas** → instala **phpMyAdmin** (en `/phpmyadmin`) y **Composer**.

Tus archivos van en la carpeta `www/` dentro del directorio de datos (la app tiene un botón para abrirla). MariaDB (o MySQL) escucha en `127.0.0.1:3306` con usuario `root` sin contraseña; desde PHP en macOS/Linux también funciona `localhost` por el socket, igual que en XAMPP.

Al cerrar la ventana, Open AMPP sigue en la bandeja del sistema con los servicios activos; **Salir** en el menú de la bandeja los detiene.

## ⌨️ Terminal

**Herramientas → Terminal → Agregar al PATH** deja disponibles estos comandos en cualquier terminal nueva:

| Comando | Qué ejecuta |
|---|---|
| `php`, `composer` | El PHP activo con el `php.ini` de Open AMPP |
| `mysql`, `mysqldump` (y `mariadb`, `mariadb-dump` con MariaDB) | El cliente de la base de datos en uso, ya conectado como root |
| `ampp` | Controla Open AMPP sin abrir la app |

```sh
ampp status                 # estado de los servicios (también los que inició la app)
ampp up                     # inicia todo en primer plano; Ctrl+C lo detiene
ampp stop [apache|php|mariadb|mysql]
ampp list                   # versiones instaladas y disponibles
ampp install php            # el PHP más reciente; también: ampp install mariadb 11.4.14, ampp install phpmyadmin
ampp upgrade                # lleva las versiones instaladas a su último parche
ampp use php 8.3.36         # versión activa
ampp use mysql 8.4.13.1      # cambia de MariaDB a MySQL (detén MariaDB antes)
ampp project add blog ~/sites/blog/public --php 8.2   # http://blog.localhost:8080
ampp project ls             # también: ampp project rm blog
ampp project add shop ~/sites/shop --https            # https://shop.localhost:8443
ampp trust                  # confiar en la CA local que firma los proyectos HTTPS
ampp php -v                 # pasa los argumentos al PHP activo (igual con composer, mariadb y mysql)
```

La app y `ampp` comparten estado: lo que inicia uno, el otro lo ve y lo puede detener.

## 🌐 Proyectos

La pestaña **Proyectos** sirve cualquier carpeta en su propio dominio, como `http://blog.localhost:8080`, con la versión de PHP que elijas (o la activa). Varias versiones conviven: cada serie de PHP que necesita un proyecto tiene su propio proceso FastCGI, y Apache dirige cada dominio al suyo con un virtual host.

- Los dominios `*.localhost` apuntan a `127.0.0.1` en Chrome, Firefox, Edge y `curl` sin configurar nada. Otros dominios (p. ej. `blog.test`) necesitan una entrada en el archivo hosts.
- Un proyecto guarda la **serie** de PHP (`8.2`), así que `ampp upgrade` y **Actualizar a …** no lo rompen.
- `localhost` y cualquier dominio desconocido siguen sirviendo `www/` y phpMyAdmin.
- Quitar un proyecto solo deja de servirlo: su carpeta nunca se borra.

### 🔒 HTTPS

Marca **Servir también por HTTPS** en un proyecto y también se sirve en `https://<dominio>:8443`. La primera vez Open AMPP crea una autoridad de certificados (CA) para tu máquina, y un certificado para los dominios con HTTPS que se renueva solo.

- La CA lleva **restricciones de nombre**: solo puede firmar `localhost`, `*.localhost` y `127.0.0.0/8`. Confiar en ella no pone en riesgo ningún otro sitio, aunque alguien robara su clave. Por eso mismo HTTPS solo se ofrece para dominios `.localhost`.
- **Confiar en la CA local** (en la pestaña Proyectos, o `ampp trust`) la agrega al almacén de confianza de tu usuario: el llavero de inicio de sesión en macOS (pide tu contraseña) y el almacén del usuario actual en Windows (pide confirmación). No hacen falta permisos de administrador. Después reinicia el navegador.
- En Linux la app muestra los comandos con `sudo` para agregarla al almacén del sistema y al de NSS que usan Chrome y Firefox.
- Firefox puede usar su propio almacén: si sigue avisando, importa `certs/local/ca.pem` en **Ajustes → Privacidad y seguridad → Certificados**.
- `mod_ssl` solo se carga cuando algún proyecto usa HTTPS, así que el HTTP normal nunca depende de él.

## 🐘 Configuración de PHP

La pestaña **PHP** edita los ajustes habituales (memoria, tamaño de subida, tiempo de ejecución, errores, zona horaria), activa o desactiva extensiones en Windows (en macOS/Linux vienen incluidas) y admite líneas libres de `php.ini`. Tus cambios se añaden al final del `php.ini` de XAMPP, así que tienen prioridad, y PHP se reinicia solo para aplicarlos.

## 🏗️ Cómo funciona

```mermaid
flowchart LR
    UI["UI React<br/>Panel · Versiones · PHP · Herramientas · Logs"] -- "comandos / eventos" --> T["App Tauri<br/>+ bandeja"]
    CLI["CLI ampp"] --> C
    T --> C["ampp-core (Rust)<br/>catálogo · instalador · supervisor"]
    C -- "descarga + SHA-256" --> R[("Catálogo<br/>releases")]
    C -- "lanza y vigila" --> A["Apache httpd<br/>:8080"]
    C --> P["PHP-FPM / php-cgi<br/>:9082 · :9083 · :9084"]
    C --> M["MariaDB o MySQL<br/>:3306"]
    A -- "FastCGI (.php)" --> P
```

- **PHP vía FastCGI, no `mod_php`**: cada versión de PHP corre en su propio puerto (`9000 + mayor·10 + menor`, p. ej. 8.3 → 9083) y Apache le pasa los `.php` con `mod_proxy_fcgi`. Así pueden convivir varias versiones a la vez.
- **Toda la lógica vive en `ampp-core`**, un crate de Rust sin dependencia de Tauri que comparten la app y el CLI `ampp`.
- **Configuración generada** desde [`templates/`](templates) en cada arranque, en la carpeta de datos del usuario.

<details>
<summary><b>📁 Dónde guarda las cosas</b></summary>

| Sistema | Carpeta de datos |
|---|---|
| macOS | `~/Library/Application Support/dev.openampp.open-ampp/` |
| Linux | `~/.local/share/open-ampp/` (o `$XDG_DATA_HOME/open-ampp`) |
| Windows | `%APPDATA%\openampp\open-ampp\data\` |

Con la variable `OPEN_AMPP_HOME` puedes usar otra carpeta (instalaciones portables, pruebas).

```text
bin/<herramienta>/<versión>/    binarios descargados
config/<herramienta>/<versión>/ httpd.conf, php.ini, php-fpm.conf, my.cnf generados
data/mariadb/<mayor.menor>/     datos de MariaDB (uno por versión, para no mezclar formatos)
data/mysql/<mayor.menor>/       datos de MySQL, separados de los de MariaDB
tools/                          phpMyAdmin y Composer
shims/                          php, composer, mysql, mariadb, ampp… para la terminal
certs/local/                    CA local y el certificado HTTPS de los proyectos
www/                            tu DocumentRoot
logs/                           un log por servicio (también visibles en la app)
state.json                      versiones instaladas/activas, puertos y ajustes de PHP
```

</details>

## 🗂️ Estructura del repositorio

| Ruta | Contenido |
|---|---|
| [`crates/ampp-core`](crates/ampp-core) | Motor en Rust: rutas, estado, catálogo, instalador, configuración, supervisor de procesos, atajos, i18n |
| [`crates/ampp-cli`](crates/ampp-cli) | El comando `ampp` |
| [`apps/desktop`](apps/desktop) | App Tauri 2 (`src-tauri/`) y UI React + TypeScript (`src/`) |
| [`templates`](templates) | Plantillas de `httpd.conf`, `php.ini` (el de XAMPP), `php-fpm.conf` y `my.cnf` |
| [`catalog`](catalog) | `manifest.json` con las versiones descargables (solo el último parche de cada rama) y su generador |
| [`binaries`](binaries) | Scripts que compilan Apache, MariaDB y PHP portables, y reempaquetan MySQL |
| [`.github/workflows`](.github/workflows) | CI, compilación de binarios y publicación de instaladores |

## 🧪 Desarrollo y pruebas

```sh
cargo test -p ampp-core -p ampp-cli                       # tests unitarios, del supervisor y del CLI (rápidos, sin red)
cargo test -p ampp-core -- --ignored                      # descarga PHP real, lo arranca y le hace una petición FastCGI
cd apps/desktop && npm run build                          # compila la UI
OPEN_AMPP_LANG=en npm run tauri dev                       # fuerza el idioma del lado de Rust (es o en)
```

Prueba de punta a punta del stack completo con paquetes locales (Apache sirve PHP, PHP consulta MariaDB por PDO, phpMyAdmin inicia sesión). Para probar MySQL, usa `OPEN_AMPP_MYSQL_PKG` en lugar de `OPEN_AMPP_MARIADB_PKG`:

```sh
OPEN_AMPP_APACHE_PKG=dist/apache-….tar.gz \
OPEN_AMPP_PHP_PKG=dist/php-….tar.gz \
OPEN_AMPP_MARIADB_PKG=dist/mariadb-….tar.gz \
  cargo test -p ampp-core --test stack -- --ignored --nocapture
```

## 📦 Binarios propios

Apache, MariaDB y PHP no publican builds portables para macOS ni Linux, así que Open AMPP los compila con los scripts de [`binaries/`](binaries) y los publica como releases `bin-<herramienta>-<versión>` desde el workflow **Binaries**.

- **Siempre al día**: los builds de PHP consultan en php.net la última versión de cada rama (de la 8.2 a la 8.6). El workflow corre a diario, compila solo lo que falte, lo publica y actualiza [`catalog/manifest.json`](catalog/manifest.json) en `main`. La app y `ampp` descargan ese catálogo al arrancar (sin red usan el incluido), así que los parches de seguridad llegan sin esperar una nueva versión de la app. Los builds de Apache y MariaDB se lanzan a mano.

- **Relocalizables**: funcionan desde cualquier carpeta (`@rpath` en macOS, `$ORIGIN` en Linux).
- **Autocontenidos**: OpenSSL, PCRE2 y expat se enlazan estáticamente; en Linux las librerías que no son de glibc van dentro del paquete y PHP es totalmente estático ([static-php-cli](https://github.com/crazywhalecc/static-php-cli)). El build falla si detecta una dependencia que no existiría en un sistema limpio (p. ej. librerías de Homebrew).
- **Compatibles**: Apache y MariaDB para Linux se compilan sobre AlmaLinux 8 (glibc 2.28); macOS apunta a macOS 11+.
- **Verificados**: cada fuente se comprueba contra su SHA-256 oficial ([`binaries/sources.sh`](binaries/sources.sh)).
- **MySQL se reempaqueta, no se compila**: Oracle ya publica builds portables, así que [`repack-mysql.sh`](binaries/repack-mysql.sh) los recorta, incluye libaio y libnuma en Linux (Ubuntu 24.04 renombró libaio) y los vuelve a publicar; el zip de Windows sale sin cambios. Las notas de cada release guardan el SHA-256 y el MD5 de cada archivo para compararlos con la página de descargas de Oracle. PHP 7.2 no puede entrar a MySQL 8.4 (no soporta `caching_sha2_password`); PHP 7.4 en adelante sí.

```sh
WORK=/tmp/ampp-build binaries/build-apache.sh dist
WORK=/tmp/ampp-build binaries/build-mariadb.sh 11.4.14 dist   # requiere cmake ≥ 3.23 y bison ≥ 3
WORK=/tmp/ampp-build binaries/build-php.sh 8.4 dist          # una rama se resuelve a su último parche
WORK=/tmp/ampp-build binaries/repack-mysql.sh 8.4.13.1 macos-arm64 dist   # Linux: en esa arquitectura, con AlmaLinux 8
GH_TOKEN=$(gh auth token) python3 catalog/generate.py         # después, regenera el catálogo
```

## 🚢 Publicar versiones

Al subir un tag `v*` corre el workflow **Release**: compila los instaladores de todas las plataformas (con el CLI `ampp` incluido), firma los artefactos de actualización y deja un borrador de release listo para publicar. Las actualizaciones se firman con la clave del secreto `TAURI_SIGNING_PRIVATE_KEY`; los secretos de firma y notarización de Apple son opcionales (ver [`release.yml`](.github/workflows/release.yml)). Al subir la versión, actualiza también los enlaces de descarga en [Instaladores](#instaladores), ya que los nombres de los archivos incluyen la versión.

## 🗺️ Hoja de ruta

- [x] **Fundaciones**: monorepo, `ampp-core`, app Tauri + React, CI en las 3 plataformas
- [x] **Catálogo e instalador**: descargas con progreso, verificación SHA-256, gestor de versiones, catálogo remoto con actualizaciones de parche
- [x] **Servicios**: Apache + PHP (FastCGI) + MariaDB o MySQL, health checks, logs en vivo, apagado limpio
- [x] **Binarios propios**: Apache, MariaDB y PHP (CLI + FPM) portables para macOS y Linux
- [x] **Pulido**: icono en la bandeja, editor de `php.ini` y extensiones, phpMyAdmin, Composer, CLI `ampp`, interfaz en español e inglés
- [x] **Distribución**: instaladores (DMG, MSI/NSIS, AppImage/deb/rpm) y actualización automática
- [x] **Proyectos**: dominios `*.localhost`, versión de PHP por proyecto
- [x] **HTTPS** para proyectos con una CA local con restricciones de nombre
- [x] **MySQL 8.4 LTS** como alternativa a MariaDB
- [ ] Firma con Developer ID de Apple y firma de código en Windows

## 🤝 Contribuir

Las contribuciones son muy bienvenidas, en español o en inglés: reportes de errores, pruebas en equipos reales, experiencias migrando desde XAMPP/MAMP/Laragon, traducciones y pull requests.

- 📘 **[Guía de contribución](CONTRIBUTING.md)** (en inglés): instalación, dónde está cada cosa, tests y convenciones.
- 🐞 **[Reportar un error](https://github.com/Jmzp/open-ampp/issues/new?template=bug_report.yml)** o **[proponer una idea](https://github.com/Jmzp/open-ampp/issues/new?template=feature_request.yml)**.
- 🌱 **[Issues para empezar](https://github.com/Jmzp/open-ampp/labels/good%20first%20issue)** (`good first issue`).
- 🔒 Problemas de seguridad: repórtalos en privado ([SECURITY.md](SECURITY.md)).

Quienes participan siguen el [Código de conducta](CODE_OF_CONDUCT.md).

## 📄 Licencia

[MIT](LICENSE) © Jorge Zapata y los contribuidores de Open AMPP. Apache, PHP, MariaDB, MySQL, phpMyAdmin y Composer se distribuyen bajo sus propias licencias.
