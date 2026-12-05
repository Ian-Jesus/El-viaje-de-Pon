extends Control
const PROLOGO_2 = preload("uid://dvq5f2cq0jnan")
const PROLOGO_3 = preload("uid://qxo182e1lbbe")

@onready var sprite: TextureRect = $TextureRect
@onready var saltar: Button = $TextureRect/Button
var contar = 0

func _ready() -> void:
	apareceBoton()

func apareceBoton():
	saltar.visible = false
	await get_tree().create_timer(2.0).timeout
	saltar.visible = true


func _on_button_pressed() -> void:
	contar+=1
	match contar:
		1:
			sprite.texture = PROLOGO_2
			apareceBoton()
		2:
			sprite.texture = PROLOGO_3
			apareceBoton()
		3:get_tree().change_scene_to_file( "uid://36p6jvu502qk")
