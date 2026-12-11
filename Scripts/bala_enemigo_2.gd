extends CharacterBody2D
var velocidad = 350
@onready var sprite: Sprite2D = $Sprite2D

func iniciar(_position,_rotation):
	Global.derrota.connect(Callable(self, "destruir"))
	Global.victoria.connect(Callable(self, "destruir"))
	position = _position
	rotation = _rotation
	velocity = Vector2(0, -velocidad).rotated(rotation)

func destruir():
	queue_free()

func _physics_process(delta):
	var collision = move_and_collide(velocity * delta)
	if collision:
		sprite.scale = Vector2(1,-1) * sprite.scale
		velocity = velocity.bounce(collision.get_normal())
		if collision.get_collider().has_method("hit"):
			collision.get_collider().hit()

func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
