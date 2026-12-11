extends Area2D
@export var tiempo:float = 1.5
@onready var sprite: Sprite2D = $Sprite2D

func iniciar(pos):
	position = Vector2(pos,500)

func _ready() -> void:
	Global.derrota.connect(Callable(self,"destruir"))
	var tween = create_tween()
	for i in range(3):
		tween.tween_property(sprite,"modulate:a",0.5,.20)
		tween.tween_interval(.1)
		tween.tween_property(sprite,"modulate:a",255,.20)
	await get_tree().create_timer(tiempo,false).timeout
	destruir()

func destruir():
	queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jugador"):
		pass # Efecto visual de peligro
