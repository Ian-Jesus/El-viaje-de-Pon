extends Node
# direcciones
const max_punt = "user://max_punt.dat"
const max_punt_legacy = "res://max_punt.dat"
const max_top10 = "user://max_top10.dat"
const max_top10_legacy = "res://max_top10.dat"

# otros
var puntuacion:int = 0

# Diccionarios
var datos_max:Dictionary={
	"max":0
	}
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
	puntuacion = 0
	cargar_max_puntuacion()
	cargar_top10()
	Global.reiniciar.connect(reiniciar)
	#reiniciar_top10()
	#reiniciar_max_puntuacion()

func reiniciar():
	puntuacion = 0
	Engine.time_scale = 1.0
func get_puntuacion() -> int:
	return puntuacion
func set_puntuacion(nueva_puntuacion):
	puntuacion = nueva_puntuacion
func sumar_puntuacion(nueva_puntuacion):
	puntuacion += nueva_puntuacion
func set_elemento_puntuacion(nueva_puntuacion):
	elemento["puntuacion"] = nueva_puntuacion
func set_elemento_nombre(nuevo_nombre):
	elemento["nombre"] = nuevo_nombre
func get_maximo() -> int:
	return datos_max["max"]
func set_maximo(nuevo_maximo):
	datos_max["max"]= nuevo_maximo

func reiniciar_max_puntuacion():
	set_maximo(0)
	var archivo = FileAccess.open(max_punt,FileAccess.WRITE)
	if archivo == null:
		push_error("No se pudo reiniciar la puntuación máxima: %s" % error_string(FileAccess.get_open_error()))
		return
	archivo.store_var(datos_max)
	archivo = null

func guardar_max_puntuacion():
	if puntuacion > get_maximo():
		set_maximo(puntuacion)
		var archivo = FileAccess.open(max_punt,FileAccess.WRITE)
		if archivo == null:
			push_error("No se pudo guardar la puntuación máxima: %s" % error_string(FileAccess.get_open_error()))
			return
		archivo.store_var(datos_max)
		archivo = null
		
func reiniciar_top10():
	for i in range(1,11):
		top10[str(i)]["puntuacion"] = 0
		top10[str(i)]["nombre"] = "IAN JESUS RODRIGUEZ MARTINEZ"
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
			top10[str(10)] = elemento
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
	#creo que esto lo puedo hacer simplemente con top10 = datos, pero no quiero tocar algo que funciona haha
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
		set_maximo(datos["max"])
	else:
		push_error("El archivo de puntuación máxima tiene un formato inválido.")
