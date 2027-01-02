extends CanvasLayer
# Soy un atrevido, como voy a tener logica y controladores de juego en el HUD HAHAHA
# Para esto debo hacer un GameController, chicos no hagan lo que yo hice en casa.
# Para proximos SPRINTS lo corrijo? un like y lo arreglo
# Temporizadores
@onready var tiempoJ: Timer = $TiempoJuego
@onready var peligroT: Timer = $PeligroT

# Etiquetas
@onready var puntuacion: Label = $Puntuacion
@onready var tiempoE: Label = $Tiempo
@onready var peligro: TextureRect = $peligro

#Variables
var tiempo: float = 0
var segAumentaNivel = [20,60,100,120,150,180,210]
const lapso = 20
var nivel = 0
var cont = 0
var puntos = 0
var antPuntos = 0
var mod = 0
var mod5 = 0
var separacion = 0
var unavez:bool=true
var detener:bool = false
var oneshot_puntos: bool = false
var oneshot_sonido: bool = false
var contarTiempo: bool = false
var segundos=0
var minutos=0

# Otros
@export var pon:Node
@export var drMedusa:Node
@export var tiempoJuego:int
@export var condicionVictoria = 100
@onready var contenedorVida: HBoxContainer = $HBoxContainer
@onready var barraVida: TextureRect = $vidaPon
@onready var barraVidaDrMedusa: TextureRect = $vidaDrMedusa
@onready var tiempo_aumentar: float = 0
# Preloads
const VIDA_PON = preload("uid://hlk4dd7t3xpi")
@export var bvp: Array[Resource] = []
@export var bvdm: Array[Resource] = []
func _ready() -> void:
	_mostrar_vida_pon()
	if tiempoJuego == -1:
		Global.infinito = true
		tiempoJ.stop()
	tiempoJ.wait_time = tiempoJuego
	Global.juego_terminado = false
	Global.tiempo = 0
	puntos = 0
	separacion = 20
	puntuacion.text = str(puntos)
	if pon.has_signal("agregarVida"):
		pon.agregarVida.connect(_mostrar_vida_pon)
	if pon.has_signal("ponDaño"):
		pon.ponDaño.connect(_mostrar_vida_pon)
	if drMedusa.has_signal("dañoDrMedusa"):
		drMedusa.dañoDrMedusa.connect(_controlador_barra_de_vida_dr_medusa)
	Global.enemigo_destruido.connect(_sumar_puntuacion)
	Global.victoria.connect(_victoria)
	Global.derrota.connect(_derrota)

func _victoria():
	_detener()
	Global.set_tiempo(tiempo)

func _derrota():
	_detener()
	Global.set_tiempo(tiempo)

func _sumar_puntuacion(_puntos: int) -> void:
	ControladorPuntuacion.sumar_puntuacion(_puntos)
	if ControladorPuntuacion.get_puntuacion() >= 100:
		ControladorLogros.desbloquear_logro.emit(16)
	if ControladorPuntuacion.get_puntuacion() >= 1000:
		ControladorLogros.desbloquear_logro.emit(17)
	if ControladorPuntuacion.get_puntuacion() >= 5000:
		ControladorLogros.desbloquear_logro.emit(18)
	if ControladorPuntuacion.get_puntuacion() >= 10000:
		ControladorLogros.desbloquear_logro.emit(19)
	if ControladorPuntuacion.get_puntuacion() >= 20000:
		ControladorLogros.desbloquear_logro.emit(20)
	if ControladorPuntuacion.get_puntuacion() >= 30000:
		ControladorLogros.desbloquear_logro.emit(21)
	if ControladorPuntuacion.get_puntuacion() >= 40000:
		ControladorLogros.desbloquear_logro.emit(22)
	if ControladorPuntuacion.get_puntuacion() >= 50000:
		ControladorLogros.desbloquear_logro.emit(23)
	if ControladorPuntuacion.get_puntuacion() >= 100000:
		ControladorLogros.desbloquear_logro.emit(24)

func _mostrar_sumar_puntacion() -> void:
	if ControladorPuntuacion.puntuacion > puntos and not oneshot_puntos:
		oneshot_puntos = true
		puntos += 1
		puntuacion.text = str(puntos)
		GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.COIN)
		await get_tree().create_timer(0.02, false).timeout
		oneshot_puntos = false

func _process(_delta: float) -> void:
	_controladorTiempo(_delta)
	_mostrar_sumar_puntacion()

func _controladorTiempo(_delta):
	if not(detener):
		if Global.infinito:
			_cronometro(_delta)
		else:
			_temporizador()
		_aumentar_dificultad_lapso()
func _detener():
	detener = true
	tiempoJ.stop()

func _temporizador():
	tiempo = tiempoJ.time_left
	contarTiempo = true
	minutos = int(tiempo) / 60
	segundos = int(tiempo) % 60
	tiempo_aumentar = segundos
	_mostrar_tiempo(minutos,segundos)
func _cronometro(delta):
	segundos += delta
	tiempo_aumentar = segundos
	if segundos >= 60:
		segundos = 0
		minutos+=1
	tiempo = segundos + (minutos*60)
	_mostrar_tiempo(minutos,segundos)

func _mostrar_tiempo(minutos,segundos):
	#print("min: ", minutos, " seg: ", segundos)
	tiempoE.text = "%02d:%02d" % [minutos, segundos]
	Global.minutos = minutos
	Global.segundos = segundos

func _aumentar_dificultad_lapso():
	if int(tiempo_aumentar) == 0:
		mod = 1
	else:
		mod = int(tiempo_aumentar) % lapso
	
	mod5 = (int(tiempo_aumentar) - 5) % lapso
	if mod == 0 and unavez:
		nivel+=1
		Global.aumentarDificultad.emit(nivel)
		_mostrar_dificultad_aumentada()
		unavez = false
	elif mod5 == 0 and not(unavez):
		unavez = true

#func aumentar_dificultad():
#	if int(tiempo_aumentar) in segAumentaNivel and unavez:
#		nivel+=1
#		Global.aumentarDificultad.emit(nivel)
#		_mostrar_dificultad_aumentada()
#		unavez = false
#	elif int(tiempo_aumentar-5) in segAumentaNivel and not(unavez):
#		unavez = true

func _mostrar_dificultad_aumentada():
	peligro.visible = true
	var tween = create_tween()
	for i in range(4):
		tween.tween_property(peligro,"modulate:a",0.5,.20)
		tween.tween_interval(.1)
		tween.tween_property(peligro,"modulate:a",255,.20)
	peligroT.start()
# esta condicion de derrota es por tiempo

# duplicare un solo sprite (con una carita) para poder ver que tienes mas vidas o menos
#func _agregar_vida_pon():
#	var v = VIDA_PON.instantiate()
#	contenedorVida.add_child(v)
#
#func _restar_vida_pon():
#	if contenedorVida.get_children():
#		contenedorVida.get_child(0).queue_free()

func _mostrar_vida_pon():
	var vida = pon.devolverVida()
	var cant_hijos = contenedorVida.get_child_count()
	if vida != cant_hijos:
		while vida > cant_hijos and not vida >= 10:
			var v = VIDA_PON.instantiate()
			contenedorVida.add_child(v)
			cant_hijos = contenedorVida.get_child_count()
		while vida < cant_hijos and not vida >= 10:
			if contenedorVida.get_children():
				var v = contenedorVida.get_child(0)
				contenedorVida.remove_child(v)
				v.queue_free()
			cant_hijos = contenedorVida.get_child_count()
		while vida > cant_hijos and vida >= 10:
			var v = VIDA_PON.instantiate()
			contenedorVida.add_child(v)
			separacion -= 10
			contenedorVida.add_theme_constant_override("separation", separacion)
			cant_hijos = contenedorVida.get_child_count()
		while vida < cant_hijos and vida >= 10 and separacion > -60:
			if contenedorVida.get_children():
				contenedorVida.get_child(0).queue_free()
				separacion += 10
				contenedorVida.add_theme_constant_override("separation", separacion)
				cant_hijos = contenedorVida.get_child_count()
	#func _restar_vida_pon():
#	if pon.has_method("devolverVida"):
#		var vida = pon.devolverVida()
#		match vida:
#			1:barraVida.texture = bvp[0]
#			2:barraVida.texture = bvp[1]
#			3:barraVida.texture = bvp[2]
#			4:barraVida.texture = bvp[3]
			
func _controlador_barra_de_vida_dr_medusa(_vidaDrMedusa):
	match _vidaDrMedusa:
		1:barraVidaDrMedusa.texture = bvdm[0]
		2:barraVidaDrMedusa.texture = bvdm[1]
		3:barraVidaDrMedusa.texture = bvdm[2]
		4:barraVidaDrMedusa.texture = bvdm[3]
		5:barraVidaDrMedusa.texture = bvdm[4]
		6:barraVidaDrMedusa.texture = bvdm[5]
		7:barraVidaDrMedusa.texture = bvdm[6]
		8:barraVidaDrMedusa.texture = bvdm[7]

func _on_tiempo_juego_timeout() -> void:
	if Global.juego_terminado:
		return
	tiempo = 0
	tiempoE.text = "00:00"
	Global.tiempo = 0
	Global.derrota.emit()

func _on_peligro_t_timeout() -> void:
	peligro.visible = false
	peligroT.stop()
