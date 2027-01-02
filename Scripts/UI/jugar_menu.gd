extends Control


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().change_scene_to_file( "uid://bns1q41lv38yg")
func _on_historia_pressed() -> void:
	Global.historia = true
	get_tree().change_scene_to_file( "uid://36p6jvu502qk")


func _on_infinito_pressed() -> void:
	Global.historia = false
	get_tree().change_scene_to_file( "uid://bkaraam4me3nv")

	
