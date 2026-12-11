extends Control
@onready var label: Label = $texto
var texto = ""
func iniciar(numero:int,pos):
	texto = "+"+ str(numero)
	position = pos

func _ready() -> void:
	label.text = texto
	iniciarAnimacion(position)

func iniciarAnimacion(_pos):
	var tween = create_tween()
	#tween.tween_property(label,"position",_pos+Vector2(0,20),1.2)
	tween.tween_property(label,"modulate:a",0,1.5)

func destruir():
	queue_free()
