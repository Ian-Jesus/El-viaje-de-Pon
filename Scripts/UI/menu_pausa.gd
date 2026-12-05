extends CanvasLayer
@onready var confSalir: Popup = $confirmacionSalir
func _ready() -> void:
	visible = false
	confSalir.visible = false

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("pausa"):
		pausarSeguir()

func pausarSeguir():
	get_tree().paused = not get_tree().paused
	visible = not visible

func _on_seguir_pressed() -> void:
	pausarSeguir()


func _on_opciones_pressed() -> void:
	get_tree().change_scene_to_file("uid://dcigxps7xjncl")


func _on_salir_pressed() -> void:
	confSalir.visible = true
