extends Parallax2D
@onready var fondo: Sprite2D = $Sprite2D

var oneshot:bool=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var tween = create_tween()
	tween.tween_property(fondo,"position:y",0,120)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	#_process_timer(.001)

func _process_timer(time):
	if not oneshot:
		oneshot=true
		await get_tree().create_timer(time).timeout
		scroll_offset.y+=1
		oneshot=false
