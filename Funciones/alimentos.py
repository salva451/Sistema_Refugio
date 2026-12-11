"""Catalogo de alimentos."""
from Funciones.permisos import exigir_admin
from Funciones.utilidades import ErrorNegocio, bd, siguiente_codigo
from Funciones.validaciones import clave_texto, limpiar_texto, validar_cantidad

UNIDADES = ("kg", "litros", "unidades")
CATEGORIAS = ("Cereales", "Lácteos", "Carnes", "Legumbres",
              "Panadería", "Bebidas", "Otros", "Aceites", "Condimentos", "Conservas",
              "Endulzantes", "Frutas", "Infusiones", "Panificados", "Proteínas",
              "Tubérculos", "Verduras")


def normalizar_categoria(texto):
    """Evita categorias duplicadas por tildes, mayusculas o espacios ('lacteos ', 'LÁCTEOS' -> 'Lácteos')."""
    clave = clave_texto(texto)
    if clave == clave_texto("Verduras y frutas"):
        return "Frutas"
    for categoria in CATEGORIAS:
        if clave_texto(categoria) == clave:
            return categoria
    texto = limpiar_texto(texto)
    return texto[:1].upper() + texto[1:].lower() if texto else ""


def _validar(nombre, categoria, unidad, raciones_por_unidad):
    nombre = limpiar_texto(nombre)
    if len(nombre) < 2:
        raise ErrorNegocio("El nombre del alimento debe tener al menos 2 caracteres.")
    if len(nombre) > 100:
        raise ErrorNegocio("El nombre del alimento no puede superar 100 caracteres.")
    categoria = normalizar_categoria(categoria)
    if categoria not in CATEGORIAS:
        raise ErrorNegocio("Seleccione una categoría válida.")
    if unidad not in UNIDADES:
        raise ErrorNegocio("Seleccione una unidad válida (kg, litros o unidades).")
    correcto, raciones = validar_cantidad(raciones_por_unidad, "Las raciones por unidad")
    if not correcto:
        raise ErrorNegocio(raciones)
    return nombre, categoria, unidad, raciones


@bd
def listar_alimentos(cur, busqueda="", categoria=None):
    """categoria = None -> todos; o el nombre de una categoria para filtrar."""
    texto = f"%{(busqueda or '').strip()}%"
    condicion = "AND categoria = %s" if categoria else ""
    parametros = (texto, texto) + ((categoria,) if categoria else ())
    cur.execute(
        "SELECT id_alimento, "
        "codigo, "
        "nombre, "
        "categoria, "
        "unidad, "
        "raciones_por_unidad "
        "FROM alimentos "
        "WHERE (nombre LIKE %s OR codigo LIKE %s) "
        f"{condicion} "
        "ORDER BY nombre",
        parametros,
    )
    return cur.fetchall()


@bd
def listar_categorias(cur):
    """Todas las categorias (la lista fija mas cualquier otra de la base), sin repetidas."""
    cur.execute("SELECT DISTINCT categoria FROM alimentos")
    categorias_conocidas = {clave_texto(categoria) for categoria in CATEGORIAS}
    categorias_extra = {}
    for fila in cur.fetchall():
        categoria = normalizar_categoria(fila["categoria"] or "")
        clave = clave_texto(categoria)
        if categoria and clave not in categorias_conocidas:
            categorias_extra[clave] = categoria
    return list(CATEGORIAS) + sorted(categorias_extra.values())


@bd
def obtener_alimento(cur, id_alimento):
    cur.execute(
        "SELECT id_alimento, "
        "codigo, "
        "nombre, "
        "categoria, "
        "unidad, "
        "raciones_por_unidad "
        "FROM alimentos "
        "WHERE id_alimento = %s",
        (id_alimento,),
    )
    fila = cur.fetchone()
    if fila is None:
        raise ErrorNegocio("No se encontró el alimento seleccionado.")
    return fila


@bd
def crear_alimento(cur, nombre, categoria, unidad, raciones_por_unidad, usuario=None):
    exigir_admin(usuario, "modificar el catálogo de alimentos")
    nombre, categoria, unidad, raciones = _validar(nombre, categoria, unidad, raciones_por_unidad)
    cur.execute(
        "SELECT 1 "
        "FROM alimentos "
        "WHERE nombre = %s",
        (nombre,),
    )
    if cur.fetchone():
        raise ErrorNegocio("Ya existe un alimento con ese nombre.")
    codigo = siguiente_codigo(cur, "alimentos", "id_alimento", "ALI")
    cur.execute(
        "INSERT INTO alimentos (codigo, nombre, categoria, unidad, raciones_por_unidad) "
        "VALUES (%s, %s, %s, %s, %s)",
        (codigo, nombre, categoria, unidad, raciones),
    )
    return codigo


@bd
def actualizar_alimento(cur, id_alimento, nombre, categoria, unidad, raciones_por_unidad, usuario=None):
    exigir_admin(usuario, "modificar el catálogo de alimentos")
    nombre, categoria, unidad, raciones = _validar(nombre, categoria, unidad, raciones_por_unidad)
    cur.execute(
        "SELECT 1 "
        "FROM alimentos "
        "WHERE nombre = %s "
        "AND id_alimento <> %s",
        (nombre, id_alimento),
    )
    if cur.fetchone():
        raise ErrorNegocio("Ya existe otro alimento con ese nombre.")
    cur.execute(
        "UPDATE alimentos "
        "SET nombre = %s, "
        "categoria = %s, "
        "unidad = %s, "
        "raciones_por_unidad = %s "
        "WHERE id_alimento = %s",
        (nombre, categoria, unidad, raciones, id_alimento),
    )
    return None
