class_name Mejora extends CharacterBody2D

var velocidad = 200
const PUNTOS = preload("uid://cnrkcno3irvgh")
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var jugador = get_tree().get_first_node_in_group("jugador")

var oneshotLogro = false
var texto = ""
var oneshot: bool = false
var puntos:int = 10
var logro_mejoras:Dictionary = {
	"BARRERA":false,
	"MULTIDISPARO":false,
	"RAPIDO":false,
	"VIDA":false
}
var tipoActual:tipo = tipo.INICIAL
enum tipo {
	INICIAL,
	BARRERA,
	MULTIDISPARO,
	RAPIDO,
	VIDA
}

func _ready() -> void:
	Global.doom.connect(Callable(self,"destruir"))

func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		if collision.get_collider().has_method("hit"):
			collision.get_collider().hit()

func iniciar(_position,_rotation):
	position = _position
	rotation = _rotation
	velocity = Vector2(0, -velocidad).rotated(rotation)

func devolver_tipo()-> tipo:
	return tipo
func devolver_tipo_actual()-> tipo:
	return tipoActual

func crear_puntos(_texto):
	var p = PUNTOS.instantiate()
	p.iniciar(_texto,position)
	get_tree().root.add_child(p)

func elegir_tipo_mejora():
	ControladorEstadisticas.sumar_powerupsUsados(1)
	var num = 4#randi_range(1,4)
	if not oneshotLogro:
		ControladorLogros.desbloquear_logro.emit(5)
		oneshotLogro = true
	elif ControladorEstadisticas.cantidad_powerupsUsados() == 3:
		ControladorEstadisticas.sumar_powerupsUsados(6)
	elif ControladorEstadisticas.cantidad_powerupsUsados() == 10:
		ControladorEstadisticas.sumar_powerupsUsados(7)
	elif ControladorEstadisticas.cantidad_powerupsUsados() == 30:
		ControladorEstadisticas.sumar_powerupsUsados(8)
	elif ControladorEstadisticas.cantidad_powerupsUsados() == 100:
		ControladorEstadisticas.sumar_powerupsUsados(9)
	elif ControladorEstadisticas.cantidad_powerupsUsados() == 500:
		ControladorEstadisticas.sumar_powerupsUsados(10)
	match num:
		1:
			tipoActual = tipo.BARRERA
			texto = "Barrera"
			logro_mejoras["BARRERA"] = true
		2:
			tipoActual = tipo.MULTIDISPARO
			texto = "Multidisparo"
			logro_mejoras["MULTIDISPARO"] = true
		3:
			tipoActual = tipo.RAPIDO
			texto = "Rapido"
			logro_mejoras["RAPIDO"] = true
		4:
			tipoActual = tipo.VIDA
			texto = "Vida"
			logro_mejoras["VIDA"] = true
	if logro_mejoras["BARRERA"] and logro_mejoras["MULTIDISPARO"] and logro_mejoras["RAPIDO"] and logro_mejoras["VIDA"]:
		ControladorLogros.desbloquear_logro.emit(4)

func mostrar_mejora():
	match (tipoActual):
		tipo.BARRERA: sprite.play("barrera")
		tipo.MULTIDISPARO: sprite.play("multidisparo")
		tipo.RAPIDO: sprite.play("rapido")
		tipo.VIDA: sprite.play("vida")

func destruir():
	queue_free()

func _on_area_deteccion_body_entered(body: Node2D) -> void:
	# Dudo un poco que sea de buena programacion destruir los dos objetos desde el script de uno... 
	# Creo que ahora que llamamos a una funcion destruir esta bien, no?
	if body.has_method("destruir") and not oneshot:
		velocidad=400
		velocity = Vector2(0, -velocidad).rotated(rotation)
		body.destruir()
		elegir_tipo_mejora()
		mostrar_mejora()
		crear_puntos(texto)
		set_collision_mask_value(5,true)
		set_collision_layer_value(2,true)
		set_collision_mask_value(3,false)
		GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.COIN)
		oneshot = true

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	destruir()
