extends CharacterBody2D
var velocidad = 400
const PUNTOS = preload("uid://cnrkcno3irvgh")
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var jugador = get_tree().get_first_node_in_group("jugador")
var tipoActual:tipo = tipo.INICIAL
enum tipo {
	INICIAL,
	BARRERA,
	MULTIDISPARO,
	RAPIDO,
	VIDA
}

var puntos:int = 10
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
		1:tipoActual = tipo.BARRERA
		2:tipoActual = tipo.MULTIDISPARO
		3:tipoActual = tipo.RAPIDO
		4:tipoActual = tipo.VIDA

func mostrar_mejora():
	match (tipoActual):
		tipo.BARRERA: sprite.play("barrera")
		tipo.MULTIDISPARO: sprite.play("multidisparo")
		tipo.RAPIDO: sprite.play("rapido")
		tipo.VIDA: sprite.play("vida")

func dar_mejora():
	match(tipoActual):
		tipo.BARRERA:jugador.invulnerable(5.0)
		tipo.MULTIDISPARO:pass
		tipo.RAPIDO:pass
		tipo.VIDA:pass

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
	if body.has_method("destruir"):
		body.destruir()
		elegir_tipo_mejora()
		mostrar_mejora()
		dar_mejora()
		crear_puntos("")
		GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.COIN)
	destruir()
