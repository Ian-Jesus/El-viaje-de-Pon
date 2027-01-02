extends Node
signal desbloquear_logro(indice)
const LOGRO = preload("uid://bx2b4vqb1trdv")
const logros = "user://logros.dat"
const logros_legacy = "res://logros.dat"
@export var logros_dicc:Dictionary = {
	"0":{#listo
		"titulo":"Y así, una vez más, el día ha sido salvado gracias a... Pon",
		"texto":"Gana el modo Historia",
		"imagenUID":"uid://ca51mprxi347t",
		"desbloqueado":false
	},
	"1":{#listo
		"titulo":"Gracias por Jugar",
		"texto":"Mira los creditos completos en x1",
		"imagenUID":"uid://crxjtrpvabbs5",
		"desbloqueado":false
	},
	"2":{#listo
		"titulo":"Infancia TikTok",
		"texto":"Mira los creditos completos en x2",
		"imagenUID":"uid://clkgevjkr75kx",
		"desbloqueado":false
	},
	"3":{
		"titulo":"Los gatos tienen 9 vidas",
		"texto":"Ten 9 vidas o mas",
		"imagenUID":"uid://hiv3ln1ib7hd",
		"desbloqueado":false
	},
	"4":{
		"titulo":"SUPER PON",
		"texto":"Usa todas las mejoras del juego en una sola partida",
		"imagenUID":"uid://cy03sy5em7fja",
		"desbloqueado":false
	},
	"5":{
		"titulo":"Primer Poder",
		"texto":"Usa por primera vez una mejora",
		"imagenUID":"uid://dqdfpvsj13ayv",
		"desbloqueado":false
	},
	"6":{
		"titulo":"Recien estamos empezando",
		"texto":"Usa 3 mejoras",
		"imagenUID":"uid://dpj8i3opeeh1m",
		"desbloqueado":false
	},
	"7":{
		"titulo":"Siento el poder!",
		"texto":"Usa 10 mejoras",
		"imagenUID":"uid://ylj0a8yxpdvo",
		"desbloqueado":false
	},
	"8":{
		"titulo":"I've got the power!",
		"texto":"Usa 30 mejoras",
		"imagenUID":"uid://cyio6ifmq71nj",
		"desbloqueado":false
	},
	"9":{
		"titulo":"EL HECHICERO... CON SUS PODERES...",
		"texto":"Usa 100 mejoras",
		"imagenUID":"uid://c7j6ku6chrlns",
		"desbloqueado":false
	},
	"10":{
		"titulo":"SUS GRANDES PODERES!!!",
		"texto":"Usa 500 mejoras",
		"imagenUID":"uid://ws4i8osbecjn",
		"desbloqueado":false
	},
	"11":{
		"titulo":"Adios malechores!",
		"texto":"Destruye 5 enemigos",
		"imagenUID":"uid://cq06hahf6kalq",
		"desbloqueado":false
	},
	"12":{
		"titulo":"Muerte 20",
		"texto":"Destruye 20 enemigos",
		"imagenUID":"uid://bxdp4augj8pfa",
		"desbloqueado":false
	},
	"13":{
		"titulo":"Muerte 60",
		"texto":"Destruye 60 enemigos",
		"imagenUID":"uid://dexdlhj4na778",
		"desbloqueado":false
	},
	"14":{
		"titulo":"El crimen nunca triunfa",
		"texto":"Destruye 200 enemigos",
		"imagenUID":"uid://dt4ku7rytrh35",
		"desbloqueado":false
	},
	"15":{
		"titulo":"* Pero nadie vino.",
		"texto":"Destruye 1.000 enemigos",
		"imagenUID":"uid://cjeu1t0ubxwq2",
		"desbloqueado":false
	},
	"16":{
		"titulo":"",
		"texto":"Supera 100 puntos",
		"imagenUID":"Supera 1.000 puntos",
		"desbloqueado":false
	},
	"17":{
		"titulo":"",
		"texto":"Supera 1.000 puntos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"18":{
		"titulo":"",
		"texto":"Supera 5.000 puntos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"19":{
		"titulo":"",
		"texto":"Supera 10.000 puntos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"20":{
		"titulo":"",
		"texto":"Supera 20.000 puntos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"21":{
		"titulo":"",
		"texto":"Supera 30.000 puntos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"22":{
		"titulo":"",
		"texto":"Supera 40.000 puntos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"23":{
		"titulo":"",
		"texto":"Supera 50.000 puntos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"24":{
		"titulo":"",
		"texto":"Supera 100.000 puntos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"25":{
		"titulo":"",
		"texto":"Dura 30 segundos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"26":{
		"titulo":"",
		"texto":"Dura 60 segundos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"27":{
		"titulo":"",
		"texto":"Dura 2 minutos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"28":{
		"titulo":"",
		"texto":"Dura 4 minutos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"29":{
		"titulo":"",
		"texto":"Dura 6 minutos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"30":{
		"titulo":"",
		"texto":"Dura 8 minutos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"31":{
		"titulo":"",
		"texto":"Dura 10 minutos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"32":{
		"titulo":"",
		"texto":"Dura 30 minutos",
		"imagenUID":"",
		"desbloqueado":false
	},
	"33":{
		"titulo":"",
		"texto":"Dura 60 minutos",
		"imagenUID":"",
		"desbloqueado":false
	}
}
var desbloqueado = false
var titulo = ""
var texto = ""
var imagenUID = ""
func _ready() -> void:
	desbloquear_logro.connect(logro_desbloqueado)
#region Lista Logros
# logros.dat guarda la lista de logros en un diccionario
 #0 - Supera la Historia
 #1 - Ver los creditos hasta el final
 #2 - Ver los creditos en x2 (nene tiktok)
 #3 - Ten +9 vidas
 #4 - Super Pon (Usa todas las mejoras del juego en una sola run)
 #5 - Usa por primera vez un power up
 #6 - Usa x cantidad de power ups
	#6 - 3 powerups
	#7 - 10 powerups
	#8 - 30 powerups
	#9 - 100 powerups
	#10 - 500 powerups
#11 - Destruye Enemigos
	#11 - 5 enemigos
	#12 - 20 enemigos
	#13 - 60 enemigos
	#14 - 200 enemigos
	#15 - 1000 enemigos
#16 - Supera x puntos
	#16 - 100 puntos
	#17 - 1.000 puntos
	#18 - 5.000 puntos
	#19 - 10.000 puntos
	#20 - 20.000 puntos
	#21 - 30.000 puntos
	#22 - 40.000 puntos
	#23 - 50.000 puntos
	#24 - 100.000 puntos
#25 - Dura x minutos
	#25 - 30 segundos
	#26 - 60 segundos
	#27 - 2 minutos
	#28 - 4 minutos
	#29 - 6 minutos
	#30 - 8 minutos
	#31 - 10 minutos
	#32 - 30 minutos
	#33 - 60 minutos
#endregion

func mostrar_logros():
	print(logros_dicc)
func set_titulo(t:String):
	titulo = t
func set_desbloqueado_dicc(t:bool,indice):
	logros_dicc[logros_dicc.keys()[indice]]["desbloqueado"] = t
func set_desbloqueado(t:bool):
	desbloqueado = t
func set_texto(t:String):
	texto = t
func set_imagenUID(t:String):
	imagenUID = t

func crear_logro(dicc:Dictionary,indice):
	var l = LOGRO.instantiate()
	l.iniciar(dicc,indice)
	add_child(l)

func reiniciar_logros():
	for i in range(33):
		logros_dicc[str(i)]["desbloqueado"] = false
	var archivo = FileAccess.open(logros,FileAccess.WRITE)
	if archivo == null:
		push_error("No se pudo guardar el top 10: %s" % error_string(FileAccess.get_open_error()))
		return
	archivo.store_var(logros_dicc)
	archivo = null

func cargar_elemento(indice):
	var elemento = logros_dicc[logros_dicc.keys()[indice]]
	set_titulo(elemento["titulo"])
	set_texto(elemento["texto"])
	if not elemento["imagenUID"] == "":
		set_imagenUID(elemento["imagenUID"])

func logro_desbloqueado(indice:int):
#problema al guardar como true el logro
	cargar_logros()
	cargar_elemento(indice)
	crear_logro(logros_dicc[logros_dicc.keys()[indice]],indice)

func cargar_logros():
	var ruta = logros if FileAccess.file_exists(logros) else logros_legacy
	if not FileAccess.file_exists(ruta):
		return
	var archivo = FileAccess.open(ruta,FileAccess.READ)
	if archivo == null:
		push_error("Error cargar: archivo de logros vacio! %s" % error_string(FileAccess.get_open_error()))
		return
	var datos = archivo.get_var()
	archivo = null
	logros_dicc = datos

func guardar_logros():
	var archivo = FileAccess.open(logros,FileAccess.WRITE)
	if archivo == null:
		push_error("Error guardar: archivo de logros vacio! %s" % error_string(FileAccess.get_open_error()))
		return
	archivo.store_var(logros_dicc)
	archivo = null
	print("guardado ")
