extends CharacterBody2D
@export var tiempo:float = 2.0

func _ready() -> void:
	Global.doom.connect(Callable(self,"destruir"))
	await get_tree().create_timer(tiempo,false).timeout
	destruir()

func iniciar(pos):
	position = Vector2(pos,500)

func destruir():
	queue_free()
