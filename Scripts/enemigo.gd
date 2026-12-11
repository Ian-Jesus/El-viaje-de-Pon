extends CharacterBody2D
var velocidad = 300
const PUNTOS = preload("uid://cnrkcno3irvgh")

var puntos:int = 10
func _ready() -> void:
	Global.derrota.connect(Callable(self,"destruir"))
	Global.victoria.connect(Callable(self,"destruir"))

func crear_puntos(_puntos:int):
	var p = PUNTOS.instantiate()
	p.iniciar(_puntos,position)
	get_tree().root.add_child(p)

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
			crear_puntos(puntos)
			GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.METEORITO_DESTRUIDO)
			Global.enemigo_destruido.emit(puntos)
	destruir()
	
