# BITÁCORA GENERAL DEL PROYECTO

**Proyecto:** Sistema de Gestión de Albergue y Comedor para Personas en Situación de Calle – REMAR

## 10 de noviembre de 2026 — Creación de la base de datos y ordenamiento de archivos posibles a utilizar

### Base de Datos y Organización Inicial
- **Diseño inicial de la base de datos:** Se creó el script inicial con la estructura de tablas en MySQL 8.0 para gestionar refugios, personas e inventario.
- **Ordenamiento de archivos:** Se clasificaron y organizaron en local los archivos base y recursos que se utilizarían para levantar el proyecto.

---

## 11 de noviembre de 2026 — Inicio de proyecto en GitHub y conexión a MySQL

### Configuración del Entorno y Repositorio
- **Inicio de proyecto (`salva541`):** Se inicializó el repositorio en GitHub subiendo la estructura base para el trabajo colaborativo del equipo.
- **Conexión a MySQL:** Se configuró e implementó el enlace entre Python y la base de datos local en MySQL mediante el conector correspondiente, verificando la comunicación exitosa.

---

## 12 de noviembre de 2026 — Carga inicial de archivos al repositorio

### Documentación y Estructura
- **Subida de archivos iniciales:** Se cargaron los primeros archivos de documentación y base al repositorio del proyecto.

---

## 13 de noviembre de 2026 — Cambios en la Base de Datos y el Archivo README

### Cambios en los nombres de la Base de Datos
- **Unificación del nombre "Albergue" :** Se actualizaron las tablas y se corrigieron plurales en `database.sql` para que tengan coherencia en todo el proyecto:
  * La base de datos ahora se llama `albergue_solidario`.
  * La tabla `refugio` pasó a llamarse `albergue` (agregando `capacidad_maxima`) y `personas` pasó a ser `beneficiarios`.
  * Se cambiaron las referencias viejas en columnas y vistas (`id_albergue`, `id_beneficiario`, `beneficiario_activo`, `vista_ocupacion_albergue`).
- **Nueva estructura de comedores y limpieza:**
  * Se agregó la tabla `comedores`, por lo que ahora el inventario, las raciones y las donaciones dependen del comedor y ya no del albergue.
  * Se quitó la tabla `movimientos_inventario` porque no era necesaria (había datos repetidos).
- **Nuevos datos para usuarios y alimentos:**
  * En la tabla `usuarios` se sumaron campos para el inicio de sesión y bloqueo (`rol`, `intentos_fallidos`, `bloqueado_hasta`).
  * En la tabla `alimentos` se agregó `raciones_por_unidad`.
- **Control de raciones entregadas (`detalle_raciones`):**
  * Se volvió a poner la tabla `detalle_raciones`, ya que es necesaria para que el inventario no solo suba con las donaciones, sino que baje bien cuando se entrega comida. Sin ella se pierde el control de los lotes y no se pueden cumplir los objetivos de evitar desperdicios ni respaldar los reportes de consumo.

### Adaptación e Interfaz
- **Ajustes y adaptación:** Se realizaron ajustes en los nombres de archivos y se adaptó la estructura inicial de la interfaz del refugio a los cambios de la base de datos.

### Actualización de Documentación
- **`README.md`:** Se subió y depuró el formato del archivo principal eliminando contenido duplicado e incluyendo la tabla con los nombres de los integrantes, sus usuarios de GitHub y los roles de cada uno en el grupo.

---

## 14 de noviembre de 2026 — Prototipo: Funciones y Visualizador del login y menu principal (base)

### Prototipo
- **Definición del diseño y arquitectura:** Se estructuró la base visual y organizativa del proyecto:
  * Se definió el mockup con todas las pantallas y sus reglas, para tener una base del mockup en Canvas.
  * Se definió y actualizó la estructura de carpetas del proyecto (`Funciones/`, `Vistas/`, `conexion.py` y `main.py`), sincronizando los cambios con la rama `pedro` y aplicando pequeños ajustes a la base de datos.
- **Interfaces desarrolladas en Tkinter:** Se implementaron las vistas iniciales del sistema:
  * Login en Tkinter con bloqueo de 3 minutos tras 3 intentos fallidos (código listo, en pruebas).
  * Menú principal en Tkinter con las camas (total, ocupadas y disponibles) en un solo recuadro (por ahora los datos muestran 0).
- **Configuración y seguridad local:** Se aseguraron los accesos de prueba a la base de datos:
  * Contraseña de MySQL protegida con `config_local.py`, y script `crear_admin.py` para crear el usuario de prueba (que obviamente no forma parte del repositorio).

### Pendiente
- **Tareas del equipo y diseño:** Siguientes pasos para continuar con el desarrollo:
  * Que el equipo termine las demás pantallas y las registre en `main.py`.
  * Corregir detalles del mockup en Canva debido a mejoras vistas en grupo por llamada.

---

## 15 de noviembre de 2026 — Prototipo: Integración de vista y función `beneficiarios.py` al menú principal base

### Módulo de Beneficiarios (Funciones y Vistas)
- **Desarrollo y pruebas de `Beneficiarios`* Se implementaron y probaron las funciones y vistas para ingresar, consultar y revisar registros de beneficiarios directamente en la base de datos.
- **Adaptación visual:** Se actualizó la vista de `Beneficiarios` adaptándola al diseño de las ventanas principales (`Login` y `Panel`), dejando funcional el subprograma de registro y revisión.

### Conexión en `main.py` y menú principal
- **Integración:** Se unió el código de la vista de beneficiarios con la interfaz principal desarrollada:
  * Se enlazó la pantalla de `Beneficiarios` con el menú de navegación en `Principal`.
  * Se actualizaron las importaciones en `main.py` (`Login`, `Principal`, `Beneficiarios`) y se registró la vista en el diccionario `MODULOS["Beneficiarios"] = Beneficiarios` para que el sistema pueda abrirlo y funcionar.

---

## 16 de noviembre de 2026 — Integración de ramas y pruebas funcionales de las primeras 3 pantallas

### Fusión y Pruebas del Sistema Base
- **Anexión de ramas:** Se integraron los avances de las ramas `pedro` y `cesar` unificando `Login`, `Panel` y `Beneficiarios` en un solo flujo funcional.
- **Prueba de conexión integral:** Se validó con éxito la comunicación entre el inicio de sesión, el panel principal y el módulo de beneficiarios con la base de datos activa, consolidando las primeras 3 pantallas funcionales.
- **Ajustes visuales:** Se realizaron mejoras menores en el menú de registro de beneficiarios y se estandarizó la configuración de tamaño general de las ventanas de la aplicación.

---

## 19 de noviembre de 2026 — Reorganización de la base de datos en el repositorio y guía en README

### Estructura y Documentación
- **Carpeta `base_de_datos/` *(Claudio Yamil)*:** Se creó el directorio `base_de_datos` en el repositorio y se movió allí el archivo SQL principal para mantener separado el código fuente de los scripts de datos.
- **Actualización de `README.md`:** Se corrigió el nombre del proyecto y se añadió una guía de instalación detallada para facilitar la ejecución local.

---

## 20 de noviembre de 2026 — Módulo de Habitaciones y Camas, Ocupación, Conexión a BD y Validaciones

### Nuevas Funcionalidades e Integración
- **Habitaciones, Camas y Ocupación:** Se creó y dejó completamente funcional el contenido del botón `Habitaciones y Camas` junto con el control de `Ocupación`.
- **Integración de módulos y conexión a BD:** Se resolvió un error de integración entre los módulos para dejar operativos los botones de navegación hacia `Habitaciones y Camas` y `Ocupaciones`, verificando la conexión activa con la base de datos.
- **Corrección de errores y validaciones:** Se corrigieron observaciones y errores de validación en los formularios (como las restricciones de longitud mínima de caracteres en nombres y apellidos) y se aplicaron mejoras generales en `Beneficiarios`.
- **Documentación:** Se hicieron ajustes adicionales en el `README.md` para mayor claridad.

---

## 22 de noviembre de 2026 — Ajustes finales en documentación

### Documentación
- **`README.md`:** Se realizaron pequeñas correcciones de formato y redacción en el archivo principal del repositorio.

---

## 25 de noviembre de 2026 — Mejora visual del menú principal y consolidación del programa preliminar

### Interfaz e Integración Final
- **Mejora estética en el menú principal:** Se actualizaron los estilos y la presentación visual del panel/menú principal para lograr un mejor aspecto en la interfaz de usuario.
- **Fusión de cambios (`Merge branch 'cesar'`):** Se integraron las últimas actualizaciones desarrolladas en la rama `cesar` hacia la rama principal.
- **Programa preliminar funcional:** Se realizaron pruebas del sistema de refugios a través de distintas ramas verificando que los módulos conectados funcionen de manera estable.
- **Soporte de base de datos:** Se incorporó un archivo temporal de prueba para agilizar la actualización y testeo de la base de datos.

---

## 27 de noviembre de 2026 — Validaciones, fechas automáticas, ajustes en raciones y alimentos, ajustes en la Base de Datos (E-R)
- **Restricción de registro en beneficiarios:** Se retiró la opción para registrar personas externas en el módulo de beneficiarios, enfocando el registro en quienes corresponden al flujo actual del albergue.
- **Validación de fecha de nacimiento:** Al registrar un beneficiario, se agregó validación sobre la fecha de nacimiento para rechazar valores imposibles (como años muy antiguos tipo `1000`), fechas futuras o fuera de un rango razonable, evitando errores en la base de datos y en los reportes.
- **Validación de carnet de identidad:** Se ajustó la regla del CI para que acepte dígitos numéricos al inicio y, de forma opcional, 2 letras al final correspondientes a la extensión departamental.
- **Formato automático en campos de fecha:** Se implementó formato automático mientras se escribe en los campos de fecha de Tkinter (`DD/MM/AAAA`): solo permite dígitos numéricos, limita la entrada a 8 números, inserta `/` automáticamente después del día y del mes, y permite borrar sin trabarse ni generar errores de formato.
- **Nuevo tipo de comida en raciones:** Se añadió `"Té"` dentro de las opciones de tipo de comida en el módulo de Raciones para cubrir la hora del té junto con el resto de turnos del comedor.
- **Eliminación de popup al crear registro o tabla:** Al crear el registro o tabla correspondiente en la vista, se quitó la ventana emergente (*popup*) de confirmación de éxito para que la interfaz se actualice directamente sin interrumpir el flujo.
- **Actualizacion de relaciones en la Base de datos:** Se arreglo las relaciones faltantes entre el usuario y el albergue.

### Pendiente
- Adaptacion y pequeños cambios a la base de datos
- Arreglar bug de estadisticas

---

## 4 de Diciembre de 2026 - Arreglos en el README, Bugfix y algunos cambios visuales
- Se corrigio errores en el README y se agrego las librerias necesarias.
- Se unieron la rama de yamil con la principal
- Se arreglo un error que deshabilitaba el bloqueo del sistema tras ingresar la contraseña de manera incorrecta.
- Se hizo algunos cambios de tipografia y se agregaron colores en los botones del sistema.
- Se agregaron datos de ejemplo para poder ver las funcionalidades del sistema.
- Se arreglo el nombre de la base de datos.

---

## 5 de Diciembre de 2026 - Actualizacion de validaciones, permisos por rol y vistas de pantallas
# Lógica de Negocio y Funciones (`Funciones/`)
Los permisos y validaciones ahora se aplican en la lógica, no solo en pantalla.

* **Permisos (`permisos.py` - Nuevo):** Se crea el módulo de control de acceso y el rol `ENCARGADO` se muestra como `TRABAJADOR`.
* **Beneficiarios (`beneficiarios.py`):** Se rechazan documentos duplicados indicando quién lo tiene; se validan nombres, teléfonos y largos; se genera el código desde el `id`; y retirar/reactivar es solo para el administrador (con baja lógica y bloqueando si tiene cama asignada).
* **Ingresos de alimentos (`donaciones.py`):** La fecha es siempre hoy (salvo ingresos históricos del administrador con motivo en observaciones); las compras son solo del administrador y piden costo por lote; y se validan categoría, unidad, vencimiento y cantidades.
* **Raciones (`raciones.py`):** El total suma alojados marcados más externos; evita repetir la misma comida el mismo día a la misma persona; descuenta con FEFO en transacción; y deja solo estimación por alimento (sin suma general).
* **Inventario y Categorías (`inventarios.py`, `alimentos.py`):** Se agrega `listar_movimientos` para entradas y consumos, y se normalizan categorías para evitar duplicados.
* **Reportes (`reportes.py`):** Solo para administrador; separa ocupación actual e histórica; separa raciones por comida y tipo de beneficiario; calcula el promedio histórico desde el primer registro; y muestra ceros o avisos limpios sin errores si no hay datos.
* **Usuarios (`usuarios.py`):** Gestión y accesos solo para el administrador, sin permitir desactivarse a sí mismo.

# Interfaz Gráfica y Pantallas
* **Ingresos de alimentos:** Aplica reglas de compras y fechas; al elegir categoría muestra sus alimentos, seleccionando el primero y su unidad.
* **Raciones:** Incluye casillas para alojados (con *"Marcar todos"*), externos, total automático y resumen previo antes de confirmar.
* **Ajustes generales:** Cambios mínimos en Inventario, Usuarios, Reportes y Beneficiarios para integrarse a las funciones nuevas (mostrando `TRABAJADOR` en Usuarios).
* **Sin avisos de éxito:** Se quitan los mensajes emergentes de éxito al crear registros en todas las pantallas.

---

## 8 de Diciembre de 2026 - Actualización de Módulos, Permisos y Validaciones

**Cambios implementados:**
- **Beneficiarios:** Se añadió filtro por estado (`Activos` por defecto, `Inactivos` y `Todos`), se renombró la acción *Eliminar* a *Retirar*, se bloquearon *Retirar* y *Reactivar* para el rol trabajador (en interfaz y lógica) y se incorporaron validaciones en pantalla para nombres, apellidos, teléfono, dirección, observaciones, dígitos no ASCII y tipos de documento.
- **Menú Principal y Navegación (`Vistas/principal.py`, `main.py`):** Se actualizó el módulo *Donaciones* a *Ingresos de alimentos*, se agregó el botón *Usuarios* (restringido junto con *Reportes* solo al administrador según `permisos.py`), se mostró el rol activo en la cabecera (ej. `· TRABAJADOR`), se conectaron datos reales para *Alimentos por vencer* y *Raciones hoy* y se corrigió el error de acceso en `main.py`.
- **Ingresos de Alimentos y Raciones (`Vistas/ingresos_alimentos.py`, antes `Vistas/donaciones.py`; `Funciones/donaciones.py`, `raciones.py`):** Se estableció la fecha de vencimiento como obligatoria tanto al agregar como al guardar productos (indicando cuál alimento requiere fecha sin alterar registros antiguos), se actualizó la etiqueta del formulario y se corrigió el umbral mínimo de cantidad para evitar que valores muy pequeños (ej. `0,004`) se redondeen a `0,00` sin registrar consumo.
- **Inventario:** Se incorporó la pestaña *Historial de entradas y consumos* con búsqueda y filtros (`Todos`, `Entradas` con `+` y `Consumos` con `-`), y se restringieron *Guardar* y *Editar* en el catálogo exclusivamente al administrador.
- **Validaciones Generales (`Funciones/validaciones.py`, `habitaciones.py`, `usuarios.py`):** Se rechazaron formatos numéricos no válidos (`1e2`, `1_000`, más de dos decimales o fracciones en productos por unidad), se controlaron enteros demasiado largos para evitar excepciones, se añadieron límites de longitud en número y descripción de habitaciones acordes a la base de datos y se restringieron tabulaciones y otros espacios en contraseñas.

**Decisiones técnicas y pruebas:**
- **Seguridad en dos capas:** La interfaz oculta o desactiva acciones no autorizadas y las funciones internas rechazan ejecuciones indebidas mediante mensajes controlados sin generar errores.
- **Mapeo de roles:** En base de datos se mantienen `ADMINISTRADOR` y `ENCARGADO`, presentándose este último como `TRABAJADOR` en la interfaz.
- **Compatibilidad y pruebas:** Se ajustaron las vistas existentes a las nuevas funciones (eliminando el cálculo global de *raciones disponibles*), se actualizaron las pruebas unitarias para reportes, validaciones, categorías sin duplicados, lote automático y estimación por alimento, y se verificó la sintaxis y los flujos de validación de forma simulada antes de la ejecución en base de datos real.

---

## 10 de Diciembre de 2026 - Validaciones de habitaciones y filtros de consulta
- **Habitaciones (`Vistas/habitaciones.py`, `Funciones/habitaciones.py`):** Se rechaza el guardado de números de habitación que contengan letras u otros caracteres no numéricos; la validación también se aplica en la función de guardado para proteger la operación aunque se invoque fuera del formulario.
- **Inventario y Ocupaciones (`Vistas/inventario.py`, `Vistas/ocupaciones.py`):** Se agregaron un filtro por categoría al catálogo de alimentos y una búsqueda de ocupaciones activas por código, cama, habitación o beneficiario, sin modificar consultas ni estructura de la base de datos.
- **Orden de consultas (`Funciones/ocupaciones.py`, `Vistas/inventario.py`):** Las ocupaciones activas se muestran por ID descendente y el catálogo por código ascendente; el orden del catálogo de alimentos utilizado en otros formularios se conserva.
- **Datos de ejemplo (`base_de_datos/datos_ejemplo_albergue_remar_corregido_v3.sql`):** Se agregó la habitación 101 y sus cuatro camas, necesarias para que carguen las primeras tres ocupaciones; se corrigieron los conteos, la forma de documentos de pasaporte y la consulta de comprobación final.
- **Categorías de alimentos (`Funciones/alimentos.py`):** Se habilitaron las categorías presentes en ambos conjuntos de datos de ejemplo para que también puedan seleccionarse al editar los alimentos.
- **Panel principal (`Vistas/principal.py`):** Se armonizó el color del menú lateral con el resto de la interfaz y, en la primera versión, la tarjeta de vencimientos mostraba los tres lotes más próximos con alimento, cantidad y fecha.
- **Resumen de inventario (`Funciones/inventarios.py`):** Se agregó una consulta separada para calcular el total de lotes por vencer o vencidos y alimentar el panel; al principio devolvía tres detalles y luego se amplió para incluir la lista completa, sin cambiar la consulta usada por otras pantallas.
- **Tarjetas y marca del panel (`Vistas/principal.py`, `Funciones/raciones.py`, `Recursos/logo_remar.png`):** Se añadieron camas fuera de servicio y un desglose de raciones de hoy por tipo de comida; se organizó el área en una cuadrícula 2×2, con lista vertical para las comidas, bordes redondeados, paleta azul-verde suave y el logo en la parte superior del menú lateral, dentro de una tarjeta clara.
- **Alertas de vencimiento (`Vistas/principal.py`, `Funciones/inventarios.py`):** Se destacaron los alimentos próximos a vencer con nombre, lote, cantidad y fecha; todos los lotes en riesgo se pueden recorrer dentro de la tarjeta con una barra lateral, usando color de alerta según su vencimiento.
- **Colores de acciones (`Vistas/componentes.py` y pantallas):** Se unificaron los botones con tonos suaves: verde para guardar y confirmar, rojo para eliminar o retirar, ámbar para acciones que requieren atención y un tono neutro para navegar o editar. En Inventario, los colores suaves ayudan a distinguir los lotes vencidos de los próximos a vencer.
- **Guía de instalación (`README.md`, `conexion.py`):** Se corrigió la ruta del script SQL, se aclaró cómo crear el archivo local de conexión y se indicó usar `crear_admin.py` para generar la cuenta inicial.

---

## 10 de Diciembre de 2026 - Barras de desplazamiento en tablas
- **Beneficiarios, Habitaciones y Camas (`Vistas/beneficiarios.py`, `Vistas/habitaciones.py`):** Se añadieron barras verticales a las tablas que no tenían desplazamiento, para poder recorrer los registros cuando superan el espacio visible.
- **Ocupaciones activas (`Vistas/ocupaciones.py`):** Se añadió una barra vertical y se habilitó el desplazamiento con la rueda del ratón.
- **Desplazamiento común (`Vistas/componentes.py`):** Se agregó el uso de la rueda del ratón a las tablas creadas con `crear_tabla`, que ya contaban con barra vertical; aplica a Inventario, Ingresos de alimentos, Raciones, Reportes y Usuarios.
- **Calendarios en campos de fecha (`Vistas/componentes.py` y formularios):** Se añadió un botón de calendario emergente en Beneficiarios, Reportes, el historial y vencimientos de Ingresos de alimentos, Raciones y el registro de accesos. Las fechas siguen permitiendo escritura manual; las fechas automáticas o restringidas solo muestran el calendario cuando el campo se habilita para una corrección histórica. Se documentó `tkcalendar` en el README.
- **Reportes (`Vistas/reportes.py`, `Funciones/reportes.py`):** Se añadió desplazamiento horizontal a la tabla para consultar todas sus columnas, se ajustaron las gráficas con una paleta suave y cuadrícula discreta, y se agregó el porcentaje de compras junto al de donaciones.
- **Días de estadía (`Funciones/reportes.py`):** Los días mostrados por estancia ahora son días completos, sin decimales; el promedio histórico conserva el cálculo basado en la duración exacta, pero se presenta redondeado a un día completo.
- **Indicadores y gráficas (`Funciones/reportes.py`, `Vistas/reportes.py`):** La estadía promedio se presenta redondeada a días completos. Se mejoró la diferenciación visual: las series múltiples usan colores distintos (incluido naranja suave) y, cuando hay una sola serie de barras, cada categoría recibe su propio color de la paleta.
- **Panel principal (`Vistas/principal.py`):** Se amplió el alto visible de la lista de alimentos por vencer, se hizo más ancha su barra vertical mediante un estilo `ttk` compatible y se habilitó el desplazamiento con la rueda del ratón al pasar sobre las filas.
- **Categorías de alimentos (`Funciones/alimentos.py`):** Se quitó “Verduras y frutas” de las opciones para evitar duplicidad con “Frutas” y se normalizan los registros con el nombre anterior como “Frutas”.

---

## 10 de Diciembre de 2026 - Legibilidad de módulos y nombre de ingresos
- **Legibilidad:** Se aclararon nombres de variables y se ordenaron bloques y consultas en Beneficiarios, Donantes, Donaciones, Inventario, Raciones, Reportes, Habitaciones, Camas, Ocupaciones y Usuarios, conservando las reglas existentes.
- **Ingresos de alimentos:** La vista y su clase pasan a llamarse `Vistas/ingresos_alimentos.py` e `IngresosAlimentos`; `Funciones/donaciones.py` y las tablas de la base conservan sus nombres. El menú sigue aceptando “Donaciones” como alias anterior.
- **Permisos:** Se nombran explícitamente los roles guardados en la base (`ROL_ADMINISTRADOR` y `ROL_ENCARGADO`); el mapeo visible y las restricciones no cambian.
- **Verificación:** Los módulos modificados compilan; las salidas de Reportes, las consultas de Donantes y el mapeo de roles se compararon con su comportamiento anterior mediante datos simulados.
- **Limpieza:** Se eliminó `Vistas/comedores.py`, que estaba vacío y no tenía imports ni referencias en el código.
- **Rediseño** Se rediseño la pantalla de login en dos columnas con el logo de REMAR y se agrego una opcion para poder ver y ocultar la contraseña.

---

## 11 de Diciembre de 2026 - Validación final de módulos, control de acceso y experiencia de usuario

### Auditoría Funcional y Pruebas de Integración
- **Seguridad en inicio de sesión y roles:** Se auditó el comportamiento de `login.py` comprobando la alternancia de visibilidad de contraseña y el temporizador de bloqueo tras tres intentos fallidos. Se verificó el aislamiento de privilegios para el perfil `TRABAJADOR`, asegurando que tanto en la interfaz como en la lógica interna (`permisos.py`) queden restringidos los módulos de `Usuarios`, `Reportes`, las compras y las bajas de beneficiarios.
- **Validación de entradas y selectores de fecha:** Se realizaron pruebas de estrés en los campos con formato automático `DD/MM/AAAA` y el componente `tkcalendar` en Beneficiarios, Ingresos de alimentos, Raciones y Reportes, confirmando el bloqueo de fechas incoherentes, caracteres especiales y formatos numéricos inválidos.
- **Fluidez en tablas y alertas del panel:** Se verificó la respuesta del desplazamiento vertical, horizontal y con rueda del ratón en las vistas principales, así como la correcta actualización en tiempo real de las tarjetas de ocupación y alertas de lotes próximos a vencer en el panel principal.
- **Integridad de base de datos y reportes:** Se ejecutaron flujos completos de registro de ingresos, entrega de raciones con descuento FEFO y cálculo de estadísticas utilizando los datos de ejemplo, validando que el inventario y los promedios históricos reflejen los movimientos sin errores.
- **Revisión de documentación y despliegue:** Se comprobó que las instrucciones de `README.md` y la estructura de carpetas (`base_de_datos/`, `Funciones/`, `Vistas/`) coincidan con los archivos actuales del repositorio para garantizar una instalación limpia.
