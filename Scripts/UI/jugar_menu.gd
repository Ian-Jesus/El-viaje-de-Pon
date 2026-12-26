extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_historia_pressed() -> void:
	get_tree().change_scene_to_file( "uid://36p6jvu502qk")


func _on_infinito_pressed() -> void:
	get_tree().change_scene_to_file( "uid://bkaraam4me3nv")

	
