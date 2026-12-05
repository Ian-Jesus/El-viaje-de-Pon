extends Node2D

const BOTONES = preload("uid://d1kp07tvhp6yx")
const BOMBA = preload("uid://c8aqt8ixb7whn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var b = BOTONES.instantiate()
	add_child(b)
	await get_tree().create_timer(10.2,false).timeout
	crear_bomba()

func crear_bomba():
	var bomba = BOMBA.instantiate()
	bomba.iniciar(Vector2(768/2,-50))
	add_child(bomba)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
