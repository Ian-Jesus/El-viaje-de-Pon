extends CharacterBody2D
signal ponDaño
const BALA = preload("uid://pna8uivww3px")

var velocidad = 550
var puede_disparar: bool = true
var invulnerabilidad = false
@export var vida = 5
@export var velocidadDisparo = 0.65
var oneshot:bool=false
var oneshotd:bool=false
# Nodos

@onready var camara:Camera2D = get_tree().get_first_node_in_group("camara")
@onready var pausa = get_tree().get_first_node_in_group("pausa") 
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(_delta):
	if Global.automatico:
		disparo()
	movimiento()
	move_and_slide()

func _process_timer(time):
	if not oneshot:
		oneshot=true
		await get_tree().create_timer(time).timeout
		print(invulnerabilidad)
		oneshot=false

func fVida()->int:
	return vida

func movimiento():
	var direction := Input.get_axis("izq", "der")
	if direction:
		velocity.x = direction * velocidad
	else:
		velocity.x = move_toward(velocity.x, 0, velocidad)
	if Input.is_action_pressed("ata") and puede_disparar and not Global.automatico:
		disparo()
		

func disparo():
	# "Muzzle" is a Marker2D placed at the barrel of the gun.
	if not oneshotd:
		oneshotd=true
		await get_tree().create_timer(0.70,false).timeout #.7
	if not oneshot:
		oneshot=true
		sprite.play("ataca")
		GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.LASER)
		var b = BALA.instantiate()
		b.iniciar($Marker2D.global_position)
		get_tree().root.add_child(b)
		puede_disparar = false
		await get_tree().create_timer(velocidadDisparo,false).timeout #.75
		puede_disparar = true
		oneshot=false

func _pon_recibe_daño():
	if not invulnerabilidad:
		if not vida <= 1:
			GAudio.create_2d_audio_at_location(position,SoundEffect.SOUND_EFFECT_TYPE.PON_DAÑO)
			sprite.play("dañado")
			pausa.pausaFrame()
		camara.trigger_shake()
		var tween = create_tween()
		for i in range(5):
			tween.tween_property(sprite,"modulate:a",0.5,.1)
			tween.tween_interval(.1)
			tween.tween_property(sprite,"modulate:a",255,.1)
			tween.tween_interval(.1)
		vida -= 1
		ponDaño.emit()
		if vida <= 0:
			Global.derrota.emit()
		invulnerable(2.0)


func invulnerable(tiempo:float):
	invulnerabilidad = true
	await get_tree().create_timer(tiempo).timeout
	invulnerabilidad = false
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == get_tree().get_first_node_in_group("mejora"):
		print(" si funciona mejora")
	else:
		print(body == get_tree().get_first_node_in_group("mejora"))
		print("body: ",body)
		print("first_node_mejora: ",get_tree().get_first_node_in_group("mejora"))
		_pon_recibe_daño()
		if body.is_in_group("enemigo2"):
			return
		if body.has_method("destruir"):
			body.destruir()
