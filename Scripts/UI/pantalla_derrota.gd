extends Control
# Etiquetas
@onready var num_puntos: Label = $VBoxContainer/puntosJuego/numPuntos
@onready var num_tiempo: Label = $VBoxContainer/puntosTiempo/numTiempo
@onready var num_total: Label = $VBoxContainer/puntosTotales/numTotal
@onready var num_record: Label = $VBoxContainer/Puntuacion_max/numRecord
@onready var minutos: Label = $VBoxContainer/puntosTiempo/minutos
var tiempo:int = 0
var puntos:int = 0
var total:int = 0
var recorrer:int = 0
var oneshot_puntos = false
var oneshot_record = false
var fin_recorrer = false
var stop = false

func _ready() -> void:
	obtener_datos()
	inicio_muestra()
	if Global.infinito:
		total = puntos + (50 * Global.tiempo)
	else:
		total = puntos + (0 * Global.tiempo)
	
	ControladorPuntuacion.set_puntuacion(total)
	ControladorPuntuacion.set_elemento_puntuacion(total)
	ControladorPuntuacion.guardar_max_puntuacion()

func inicio_muestra():
	num_puntos.text = str(ControladorPuntuacion.puntuacion)
	num_total.text = "0"
	num_tiempo.text = str("50 x ",tiempo)
	num_record.text= str(ControladorPuntuacion.get_maximo())

func obtener_datos():
	tiempo = Global.tiempo
	puntos = ControladorPuntuacion.get_puntuacion()

func _process(_delta: float) -> void:
	_mostrar_sumar_puntacion()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		stop = true
		num_total.text = str(total)

func _mostrar_sumar_puntacion() -> void:
	if total > recorrer and not oneshot_puntos and not stop:
		oneshot_puntos = true
		recorrer += 10
		minutos.text = "(%02d:%02d)" % [Global.minutos, Global.segundos]
		num_tiempo.text = "+"+str(tiempo*50)
		num_total.text = str(recorrer)
		GAudio.create_2d_audio(SoundEffect.SOUND_EFFECT_TYPE.COIN)
		await get_tree().create_timer(0.02, false).timeout
		oneshot_puntos = false
	elif stop or (total <= recorrer and not (fin_recorrer)):
		_cambiar_record()
		fin_recorrer = true

func _cambiar_record():
	if total == ControladorPuntuacion.get_maximo() and not (oneshot_record):
		oneshot_record = true
		var lTiempo = 0.4
		var tween = create_tween()
		tween.tween_property(num_record,"scale",Vector2(2,2),lTiempo)
		tween.tween_interval(lTiempo)
		tween.tween_property(num_record,"scale",Vector2(1,1),lTiempo)
		tween.tween_interval(lTiempo)
		num_record.text = str(ControladorPuntuacion.get_maximo())

func _on_line_edit_text_submitted(text: String) -> void:
	if fin_recorrer:
		ControladorPuntuacion.elemento["nombre"] = text
		ControladorPuntuacion.guardar_top10()
		get_tree().change_scene_to_file("uid://dmsd4x8l24y4u")
