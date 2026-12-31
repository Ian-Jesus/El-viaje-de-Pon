class_name Mejora extends CharacterBody2D
var velocidad = 200
const PUNTOS = preload("uid://cnrkcno3irvgh")
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var jugador = get_tree().get_first_node_in_group("jugador")
var texto = ""
var oneshot: bool = false
var tipoActual:tipo = tipo.INICIAL
enum tipo {
	INICIAL,
	BARRERA,
	MULTIDISPARO,
	RAPIDO,
	VIDA
}

var puntos:int = 10
func devolver_tipo()-> tipo:
	return tipo
func devolver_tipo_actual()-> tipo:
	return tipoActual
func _ready() -> void:
	Global.derrota.connect(Callable(self,"destruir"))
	Global.victoria.connect(Callable(self,"destruir"))

func crear_puntos(_texto):
	var p = PUNTOS.instantiate()
	p.iniciar(_texto,position)
	get_tree().root.add_child(p)

func elegir_tipo_mejora():
	var num = randi_range(1,4)
	match num:
		1:
			tipoActual = tipo.BARRERA
			texto = "Barrera"
		2:
			tipoActual = tipo.MULTIDISPARO
			texto = "Multidisparo"
		3:
			tipoActual = tipo.RAPIDO
			texto = "Rapido"
		4:
			tipoActual = tipo.VIDA
			texto = "Vida"

func mostrar_mejora():
	match (tipoActual):
		tipo.BARRERA: sprite.play("barrera")
		tipo.MULTIDISPARO: sprite.play("multidisparo")
		tipo.RAPIDO: sprite.play("rapido")
		tipo.VIDA: sprite.play("vida")

func destruir():
	queue_free()

func iniciar(_position,_rotation):
	position = _position
	rotation = _rotation
	velocity = Vector2(0, -velocidad).rotated(rotation)

func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		if collision.get_collider().has_method("hit"):
			collision.get_collider().hit()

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
