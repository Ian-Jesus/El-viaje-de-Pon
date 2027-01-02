extends Node
var estadisticas = "user://estadisticas.dat"
var estadisticas_legacy = "res://estadisticas.dat"

var estadisticas_dicc = {
	"tiempoTotal":0.0,
	"enemigosMuertosTotal":0,
	"powerupsUsados":0,
	"enemigo1":0,
	"enemigo2":0
}

func _ready() -> void:
	Global.enemigo_destruido.connect(contar_enemigos)

func contar_enemigos():
	sumar_enemigosMuertosTotal(1)
	if cantidad_enemigosMuertosTotal() == 5:
		ControladorLogros.desbloquear_logro.emit(11)
	if cantidad_enemigosMuertosTotal() == 20:
		ControladorLogros.desbloquear_logro.emit(12)
	if cantidad_enemigosMuertosTotal() == 60:
		ControladorLogros.desbloquear_logro.emit(13)
	if cantidad_enemigosMuertosTotal() == 200:
		ControladorLogros.desbloquear_logro.emit(14)
	if cantidad_enemigosMuertosTotal() == 1000:
		ControladorLogros.desbloquear_logro.emit(15)

func sumar_enemigosMuertosTotal(numero:int):
	estadisticas_dicc["enemigosMuertosTotal"] += numero
func sumar_powerupsUsados(numero:int):
	estadisticas_dicc["powerupsUsados"] += numero
func cantidad_powerupsUsados() -> int:
	return estadisticas_dicc["powerupsUsados"]
func cantidad_enemigosMuertosTotal() -> int:
	return estadisticas_dicc["enemigosMuertosTotal"]
func cargar_estadisticas():
	
	var ruta = estadisticas if FileAccess.file_exists(estadisticas) else estadisticas_legacy
	if not FileAccess.file_exists(ruta):
		return
	var archivo = FileAccess.open(ruta,FileAccess.READ)
	if archivo == null:
		push_error("Error cargar: archivo de estadisticas vacio! %s" % error_string(FileAccess.get_open_error()))
		return
	var datos = archivo.get_var()
	archivo = null
	estadisticas_dicc = datos

func guardar_estadisticas():
	var archivo = FileAccess.open(estadisticas,FileAccess.WRITE)
	if archivo == null:
		push_error("Error guardar: archivo de estadisticas vacio! %s" % error_string(FileAccess.get_open_error()))
		return
	archivo.store_var(estadisticas_dicc)
	archivo = null
