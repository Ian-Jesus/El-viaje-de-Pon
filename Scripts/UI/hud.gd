extends CanvasLayer
# Soy un atrevido, como voy a tener logica y controladores de juego en el HUD HAHAHA
# Para esto debo hacer un GameController, chicos no hagan lo que yo hice en casa.
# Para proximos SPRINTS lo corrijo? un like y lo arreglo
# Temporizadores
@onready var tiempoJ: Timer = $TiempoJuego
@onready var inicioT: Timer = $InicioTimer
@onready var peligroT: Timer = $PeligroT
# Etiquetas
@onready var mensaje: Label = $Mensaje
@onready var puntuacion: Label = $Puntuacion
@onready var tiempoE: Label = $Tiempo

@onready var peligro: TextureRect = $peligro
var tiempo: float = 0
#Variables
var segAumentaNivel = [20,60,100,120,150,180,210]
var nivel = 0
var cont = 0
var puntos = 0
var antPuntos = 0

@onready var audio: AudioStreamPlayer = $AudioStreamPlayer
@export var pon:Node
@export var drMedusa:Node
@export var condicionVictoria = 100
var unavez:bool=true
var detener:bool = false
var oneshot_puntos: bool = false
var oneshot_sonido: bool = false
var contarTiempo: bool = false
# Otros
@onready var barraVida: TextureRect = $vidaPon
@onready var barraVidaDrMedusa: TextureRect = $vidaDrMedusa

# Preloads
@export var bvp: Array[Resource] = []
@export var bvdm: Array[Resource] = []
func _ready() -> void:
	Global.juego_terminado = false
	Global.tiempo = 0
	puntos = 0
	puntuacion.text = str(puntos)
	_iniciarTimer()
	if pon.has_signal("ponDaño"):
		pon.ponDaño.connect(Callable(self,"_controlador_barra_de_vida_pon"))
	if drMedusa.has_signal("dañoDrMedusa"):
		drMedusa.dañoDrMedusa.connect(Callable(self,"_controlador_barra_de_vida_dr_medusa"))
	Global.enemigo_destruido.connect(_sumar_puntuacion)
	Global.victoria.connect(_victoria)
	Global.derrota.connect(_derrota)

func _victoria():
	_detener_temporizador()
	Global.tiempo = tiempo

func _derrota():
	_detener_temporizador()

func _sumar_puntuacion(_puntos: int) -> void:
	ControladorPuntuacion.puntuacion += _puntos

func _mostrar_sumar_puntacion() -> void:
	if ControladorPuntuacion.puntuacion > puntos and not oneshot_puntos:
		oneshot_puntos = true
		puntos += 1
		puntuacion.text = str(puntos)
		await get_tree().create_timer(0.02, false).timeout
		oneshot_puntos = false

func _sonido_incremental() -> void:
	if ControladorPuntuacion.puntuacion > puntos and not oneshot_sonido:
		oneshot_sonido = true
		audio.play()
		await get_tree().create_timer(0.23, false).timeout
		oneshot_sonido = false

func _process(_delta: float) -> void:
	if not(detener):
		_cronometro()
		_temporizador()
	_mostrar_sumar_puntacion()
	_sonido_incremental()

func _detener_temporizador():
	detener = true
	tiempoJ.stop()
func _temporizador():
	tiempo = tiempoJ.time_left
	contarTiempo = true
	var minutos: int = int(tiempo) / 60
	var segundos: int = int(tiempo) % 60
	# Actualiza el Label usando formato con ceros a la izquierda
	tiempoE.text = "%02d:%02d" % [minutos, segundos]
	Global.minutos = minutos
	Global.segundos = segundos
func _cronometro():
	# Calcula el tiempo restante restando el tiempo transcurrido al tiempo total
	var tiempo_restante: float = tiempoJ.wait_time - tiempoJ.time_left
	# Da formato al texto para mostrar minutos y segundos (MM:SS)
	var minutos: int = int(tiempo_restante) / 60
	var segundos: int = int(tiempo_restante) % 60
	# Actualiza el Label usando formato con ceros a la izquierda
	#tiempoE.text = "%02d:%02d" % [minutos, segundos]
	if int(tiempo_restante) in segAumentaNivel and unavez:
		nivel+=1
		Global.aumentarDificultad.emit(nivel)
		_mostrar_dificultad_aumentada()
		unavez = false
	elif int(tiempo_restante-5) in segAumentaNivel and not(unavez):
		unavez = true

func _mostrar_dificultad_aumentada():
	peligro.visible = true
	var tween = create_tween()
	for i in range(4):
		tween.tween_property(peligro,"modulate:a",0.5,.20)
		tween.tween_interval(.1)
		tween.tween_property(peligro,"modulate:a",255,.20)
	peligroT.start()
# esta condicion de derrota es por tiempo


func _iniciarTimer():
	cont+=1
	mensaje.text = ""
	inicioT.start()

func _on_inicio_timer_timeout() -> void:
	cont+=1
	match cont:
		1:
			mensaje.text = "Este texto se coló por un agujero de gusano"
			inicioT.start()
		2:
			#mensaje.text = "Pon Preparado!"
			inicioT.start()
		3:
			#mensaje.text = "Salva al Mundo!"
			inicioT.start()
		5:
			mensaje.text = ""
		6:
			$InicioTimer.stop()

func _controlador_barra_de_vida_pon():
	if pon.has_method("fVida"):
		var vida = pon.fVida()
		match vida:
			1:barraVida.texture = bvp[0]
			2:barraVida.texture = bvp[1]
			3:barraVida.texture = bvp[2]
			4:barraVida.texture = bvp[3]
			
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
