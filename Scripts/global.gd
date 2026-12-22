extends Node
const max_punt = "user://max_punt.dat"
const max_punt_legacy = "res://max_punt.dat"
const max_top10 = "user://max_top10.dat"
const max_top10_legacy = "res://max_top10.dat"
signal enemigo_destruido(_puntos:int)
signal derrota
signal victoria
signal aumentarDificultad(nivelDificultad:int)
var automatico:bool = false
var oneshot:bool=false
var puntuacion:int = 0
var tiempo:int = 0
var nombre:String = ""
var juego_terminado: bool = false
var minutos=0
var segundos=0
var datos_max:Dictionary={
	"max":0
}
var puntos = 0
var elemento:Dictionary= {
	"nombre":"",
	"puntuacion":0
	}
var top10:Dictionary= {
	"1":{
		"nombre":"",
		"puntuacion":0
		},
	"2":{
		"nombre":"",
		"puntuacion":0
		},
	"3":{
		"nombre":"",
		"puntuacion":0
		},
	"4":{
		"nombre":"",
		"puntuacion":0
		},
	"5":{
		"nombre":"",
		"puntuacion":0
		},
	"6":{
		"nombre":"",
		"puntuacion":0
		},
	"7":{
		"nombre":"",
		"puntuacion":0
		},
	"8":{
		"nombre":"",
		"puntuacion":0
		},
	"9":{
		"nombre":"",
		"puntuacion":0
		},
	"10":{
		"nombre":"",
		"puntuacion":0
		}
}

func _ready() -> void:
	cargar_max_puntuacion()
	cargar_top10()
	#reiniciar_top10()
	#reiniciar_max_puntuacion()
	derrota.connect(Callable(self,"_derrota"))
	victoria.connect(Callable(self,"_victoria"))

func _process_timer(time):
	if not oneshot:
		oneshot=true
		await get_tree().create_timer(time).timeout
		print("-")
		oneshot=false

func _victoria():
	if juego_terminado:
		return
	juego_terminado = true
	#guardar_max_puntuacion()
#	get_tree().change_scene_to_file("uid://ckoiffb6wcmpj")
	call_deferred("_cambiar_escena_v")

func _derrota():
	if juego_terminado:
		return
	juego_terminado = true
	#guardar_max_puntuacion()
	call_deferred("_cambiar_escena_d")

func _cambiar_escena_v():
	get_tree().change_scene_to_file("uid://b71q1rtiudscd")
	
func _cambiar_escena_d():
	get_tree().change_scene_to_file("uid://b8gi5dfubn3ib")

func reiniciar_max_puntuacion():
	datos_max["max"] = 0
	var archivo = FileAccess.open(max_punt,FileAccess.WRITE)
	if archivo == null:
		push_error("No se pudo guardar la puntuación máxima: %s" % error_string(FileAccess.get_open_error()))
		return
	archivo.store_var(datos_max)
	archivo = null

func guardar_max_puntuacion():
	if puntuacion > datos_max["max"]:
		datos_max["max"] = puntuacion
		var archivo = FileAccess.open(max_punt,FileAccess.WRITE)
		if archivo == null:
			push_error("No se pudo guardar la puntuación máxima: %s" % error_string(FileAccess.get_open_error()))
			return
		archivo.store_var(datos_max)
		archivo = null
		
func reiniciar_top10():
	for i in range(1,11):
		top10[str(i)]["puntuacion"] = 0
		top10[str(i)]["nombre"] = "IAN JESUS"
	var archivo = FileAccess.open(max_top10,FileAccess.WRITE)
	if archivo == null:
		push_error("No se pudo guardar el top 10: %s" % error_string(FileAccess.get_open_error()))
		return
	archivo.store_var(top10)
	archivo = null
func guardar_top10():
	var num = 0
	if puntuacion > top10["10"]["puntuacion"]:
		while not num == 10 and puntuacion >= top10[str(10-num)]["puntuacion"]:
			num+=1
		num-=1
		if num == 0:
			top10[str(10-num)] = elemento
		else: # num = 9
			var sig = elemento.duplicate()
			while num >= 0:
				var ant = top10[str(10-num)]
				top10[str(10-num)] = sig
				sig = ant
				num-=1
			# top10[9] = ant
			# ant = top10[10]
			# top10[10] = sig
		var archivo = FileAccess.open(max_top10,FileAccess.WRITE)
		if archivo == null:
			push_error("No se pudo guardar el top 10: %s" % error_string(FileAccess.get_open_error()))
			return
		archivo.store_var(top10)
		archivo = null

func cargar_top10():
	var ruta = max_top10 if FileAccess.file_exists(max_top10) else max_top10_legacy
	if not FileAccess.file_exists(ruta):
		return
	var archivo = FileAccess.open(ruta,FileAccess.READ)
	if archivo == null:
		push_error("no funciono xd")
		return
	var datos: Variant = archivo.get_var()
	archivo = null
	if datos is Dictionary:
		for i in range(1,11):
			top10[str(i)] = datos[str(i)]

func cargar_max_puntuacion():
	var ruta = max_punt if FileAccess.file_exists(max_punt) else max_punt_legacy
	if not FileAccess.file_exists(ruta):
		return
	var archivo = FileAccess.open(ruta,FileAccess.READ)
	if archivo == null:
		push_error("No se pudo cargar la puntuación máxima: %s" % error_string(FileAccess.get_open_error()))
		return
	var datos: Variant = archivo.get_var()
	archivo = null
	if datos is Dictionary and datos.get("max") is int:
		datos_max["max"] = datos["max"]
	else:
		push_error("El archivo de puntuación máxima tiene un formato inválido.")
