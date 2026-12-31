extends Control
@onready var label: Label = $texto
var texto = ""
func iniciar(_texto,pos):
	if typeof(_texto) == TYPE_INT:
		texto = "+"+ str(_texto)
	elif typeof(_texto) == TYPE_STRING:
		texto = _texto
	else:
		print("Error con el tipo de texto para los puntos de: ",self)
	position = pos

func _ready() -> void:
	label.text = texto
	iniciarAnimacion(position)

func iniciarAnimacion(_pos):
	var tween = create_tween()
	#tween.tween_property(label,"position",_pos+Vector2(0,20),1.2)
	tween.tween_property(label,"modulate:a",0,1.5)
	await get_tree().create_timer(2).timeout
	destruir()

func destruir():
	queue_free()
