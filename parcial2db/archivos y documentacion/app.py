"""
API REST - Sistema de Expedientes (Delgado & Delgado)
Flask + mysql-connector-python
"""
import os
import mysql.connector
from mysql.connector import Error
from flask import Flask, jsonify, request
from werkzeug.security import generate_password_hash, check_password_hash

app = Flask(__name__)
app.json.ensure_ascii = False          # que los acentos salgan bien en el JSON

DB_CONFIG = {
    "host":     os.getenv("DB_HOST", "127.0.0.1"),
    "port":     int(os.getenv("DB_PORT", "3306")),
    "user":     os.getenv("DB_USER", "root"),
    "password": os.getenv("DB_PASSWORD", "root"),
    "database": os.getenv("DB_NAME", "bufete_db"),
}


# ---------------------------------------------------------------
# Conexion a la base de datos (integracion Python <-> MySQL)
# ---------------------------------------------------------------
def get_connection():
    return mysql.connector.connect(**DB_CONFIG)


def query(sql, params=None, one=False):
    """SELECT -> lista de diccionarios (o un solo diccionario)."""
    conn = get_connection()
    try:
        cur = conn.cursor(dictionary=True)
        cur.execute(sql, params or ())
        rows = cur.fetchall()
        return (rows[0] if rows else None) if one else rows
    finally:
        conn.close()


def execute(sql, params=None):
    """INSERT -> devuelve el id generado."""
    conn = get_connection()
    try:
        cur = conn.cursor()
        cur.execute(sql, params or ())
        conn.commit()
        return cur.lastrowid
    finally:
        conn.close()


def faltan(data, campos):
    return [c for c in campos if data.get(c) in (None, "")]


@app.errorhandler(Error)
def error_bd(e):
    # 1062 = duplicado, 1452 = llave foranea inexistente
    codigo = 409 if e.errno in (1062, 1452) else 500
    return jsonify({"error": "Error de base de datos", "detalle": str(e.msg)}), codigo


# ---------------------------------------------------------------
# Raiz / salud
# ---------------------------------------------------------------
@app.get("/")
def raiz():
    return jsonify({"api": "Delgado & Delgado - Expedientes", "estado": "ok"})


# ---------------------------------------------------------------
# LOGIN y USUARIOS
# ---------------------------------------------------------------
@app.post("/usuarios")
def crear_usuario():
    d = request.get_json(force=True)
    f = faltan(d, ["username", "password", "id_rol"])
    if f:
        return jsonify({"error": "Faltan campos", "campos": f}), 400
    nuevo_id = execute(
        "INSERT INTO usuario (username, password_hash, id_rol, id_abogado) VALUES (%s,%s,%s,%s)",
        (d["username"], generate_password_hash(d["password"]), d["id_rol"], d.get("id_abogado")),
    )
    return jsonify({"mensaje": "Usuario creado", "id_usuario": nuevo_id}), 201


@app.post("/login")
def login():
    d = request.get_json(force=True)
    f = faltan(d, ["username", "password"])
    if f:
        return jsonify({"error": "Faltan campos", "campos": f}), 400
    u = query(
        "SELECT u.id_usuario, u.username, u.password_hash, r.nombre AS rol "
        "FROM usuario u JOIN rol r ON r.id_rol = u.id_rol WHERE u.username = %s",
        (d["username"],), one=True,
    )
    if not u or not check_password_hash(u["password_hash"], d["password"]):
        return jsonify({"error": "Usuario o contraseña incorrectos"}), 401
    return jsonify({"mensaje": "Acceso concedido", "usuario": u["username"], "rol": u["rol"]})


# ---------------------------------------------------------------
# CATALOGOS: aseguradoras, tipos de proceso, juzgados, abogados, conductores
# ---------------------------------------------------------------
@app.get("/aseguradoras")
def listar_aseguradoras():
    return jsonify(query("SELECT * FROM aseguradora ORDER BY nombre"))


@app.post("/aseguradoras")
def crear_aseguradora():
    d = request.get_json(force=True)
    if faltan(d, ["nombre"]):
        return jsonify({"error": "Falta el campo nombre"}), 400
    nuevo_id = execute("INSERT INTO aseguradora (nombre, logo_url) VALUES (%s,%s)",
                       (d["nombre"], d.get("logo_url")))
    return jsonify({"mensaje": "Aseguradora creada", "id_aseguradora": nuevo_id}), 201


@app.get("/tipos-proceso")
def listar_tipos():
    return jsonify(query("SELECT * FROM tipo_proceso ORDER BY nombre"))


@app.post("/tipos-proceso")
def crear_tipo():
    d = request.get_json(force=True)
    if faltan(d, ["nombre"]):
        return jsonify({"error": "Falta el campo nombre"}), 400
    nuevo_id = execute("INSERT INTO tipo_proceso (nombre) VALUES (%s)", (d["nombre"].upper(),))
    return jsonify({"mensaje": "Tipo de proceso creado", "id_tipo_proceso": nuevo_id}), 201


@app.get("/juzgados")
def listar_juzgados():
    return jsonify(query("SELECT * FROM juzgado ORDER BY nombre"))


@app.post("/juzgados")
def crear_juzgado():
    d = request.get_json(force=True)
    if faltan(d, ["nombre"]):
        return jsonify({"error": "Falta el campo nombre"}), 400
    nuevo_id = execute("INSERT INTO juzgado (nombre) VALUES (%s)", (d["nombre"],))
    return jsonify({"mensaje": "Juzgado creado", "id_juzgado": nuevo_id}), 201


@app.get("/abogados")
def listar_abogados():
    return jsonify(query("SELECT * FROM abogado ORDER BY apellido, nombre"))


@app.post("/abogados")
def crear_abogado():
    d = request.get_json(force=True)
    f = faltan(d, ["nombre", "apellido"])
    if f:
        return jsonify({"error": "Faltan campos", "campos": f}), 400
    nuevo_id = execute("INSERT INTO abogado (nombre, apellido, correo) VALUES (%s,%s,%s)",
                       (d["nombre"], d["apellido"], d.get("correo")))
    return jsonify({"mensaje": "Abogado creado", "id_abogado": nuevo_id}), 201


@app.get("/conductores")
def listar_conductores():
    return jsonify(query("SELECT * FROM conductor ORDER BY nombre_completo"))


@app.post("/conductores")
def crear_conductor():
    d = request.get_json(force=True)
    if faltan(d, ["nombre_completo"]):
        return jsonify({"error": "Falta el campo nombre_completo"}), 400
    nuevo_id = execute("INSERT INTO conductor (nombre_completo) VALUES (%s)", (d["nombre_completo"],))
    return jsonify({"mensaje": "Conductor creado", "id_conductor": nuevo_id}), 201


# ---------------------------------------------------------------
# EXPEDIENTES
# ---------------------------------------------------------------
@app.get("/expedientes")
def listar_expedientes():
    """Usa la vista v_expedientes_detalle. Filtros opcionales:
    ?aseguradora=ASSA&tipo=PENAL&abogado=Gray&estado=CERRADO&q=texto"""
    sql = "SELECT * FROM v_expedientes_detalle WHERE 1=1"
    params = []
    if request.args.get("aseguradora"):
        sql += " AND aseguradora = %s"
        params.append(request.args["aseguradora"])
    if request.args.get("tipo"):
        sql += " AND tipo_proceso = %s"
        params.append(request.args["tipo"].upper())
    if request.args.get("estado"):
        sql += " AND estado = %s"
        params.append(request.args["estado"].upper())
    if request.args.get("abogado"):
        sql += " AND abogado LIKE %s"
        params.append(f"%{request.args['abogado']}%")
    if request.args.get("q"):
        sql += " AND (conductor LIKE %s OR numero_caso LIKE %s OR codigo_expediente LIKE %s)"
        params += [f"%{request.args['q']}%"] * 3
    sql += " ORDER BY fecha_inicio DESC"
    datos = query(sql, params)
    return jsonify({"total": len(datos), "expedientes": datos})


@app.get("/expedientes/<int:id_expediente>")
def obtener_expediente(id_expediente):
    exp = query("SELECT * FROM v_expedientes_detalle WHERE id_expediente = %s",
                (id_expediente,), one=True)
    if not exp:
        return jsonify({"error": "Expediente no encontrado"}), 404
    return jsonify(exp)


@app.post("/expedientes")
def crear_expediente():
    """Replica el asistente 'Nuevo Expediente' (3 pasos) del prototipo."""
    d = request.get_json(force=True)
    obligatorios = ["codigo_expediente", "numero_caso", "id_conductor", "id_aseguradora",
                    "id_tipo_proceso", "id_abogado", "id_juzgado", "fecha_inicio"]
    f = faltan(d, obligatorios)
    if f:
        return jsonify({"error": "Faltan campos", "campos": f}), 400
    nuevo_id = execute(
        """INSERT INTO expediente
           (codigo_expediente, numero_caso, id_conductor, id_aseguradora, id_tipo_proceso,
            id_abogado, id_juzgado, id_estado, fecha_inicio, fecha_fin, formato)
           VALUES (%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)""",
        (d["codigo_expediente"], d["numero_caso"], d["id_conductor"], d["id_aseguradora"],
         d["id_tipo_proceso"], d["id_abogado"], d["id_juzgado"],
         d.get("id_estado", 1),                 # 1 = PENDIENTE por defecto
         d["fecha_inicio"], d.get("fecha_fin"), d.get("formato")),
    )
    return jsonify({"mensaje": "Expediente creado", "id_expediente": nuevo_id}), 201


# ---------------------------------------------------------------
# DASHBOARD y AGENDA (usan las otras vistas)
# ---------------------------------------------------------------
@app.get("/dashboard/resumen")
def dashboard_resumen():
    return jsonify(query("SELECT * FROM v_resumen_estados"))


@app.get("/dashboard/agenda")
def dashboard_agenda():
    return jsonify(query("SELECT * FROM v_agenda_dia"))


@app.get("/reportes/por-abogado")
def reporte_por_abogado():
    return jsonify(query("SELECT * FROM v_expedientes_por_abogado ORDER BY total_expedientes DESC"))


if __name__ == "__main__":
    app.run(debug=True, port=5000)
