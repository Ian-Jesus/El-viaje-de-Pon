extends CanvasLayer
@onready var pon: TextureRect = $Botones/pon
@onready var arriba: TextureRect = $Botones/Arriba
@onready var ataque: TextureRect = $Botones/ataque


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.automatico:
		ataque.visible = false
		arriba.visible = false
	else:
		ataque.visible = true
		arriba.visible = true
	process_mode = Node.PROCESS_MODE_PAUSABLE
	await movimientoPon()
	await get_tree().create_timer(5.0,false).timeout
	destruir()

func movimientoPon():
	var tween = get_tree().create_tween()
	for i in range(2):
		var p = 40
		tween.tween_interval(.5)
		tween.tween_property(pon, "position:x", 450+p, .75)
		tween.tween_interval(.5)
		tween.tween_property(pon, "position:x", 350+p, .75)
		tween.tween_interval(.5)
		tween.tween_property(pon, "position:x", 250+p, .75)
		tween.tween_interval(.5)
		tween.tween_property(pon, "position:x", 350+p, .75)



func destruir():
	queue_free()
