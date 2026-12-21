extends CharacterBody2D

var direction_x: float
var speed := 120
@export var jump_strength := 350
@export var gravity := 980

func _ready() -> void:
	add_to_group('player')

func get_input():
	direction_x = Input.get_axis("left", "right")
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_strength
	if Input.is_action_just_released("jump") and velocity.y < -100 and !is_on_floor():
		velocity.y = -100

func apply_gravity(delta):
	velocity.y += gravity * delta

func _physics_process(delta: float) -> void:
	get_input()
	velocity.x = direction_x * speed
	apply_gravity(delta)
	animation()
	if Global.parts_collected >= 2:
		speed = 140
		jump_strength = 420
		gravity = 1060
	move_and_slide()

func animation():
	$AnimatedSprite2D.flip_h = direction_x < 0
	if is_on_floor():
		$AnimatedSprite2D.animation = 'walking' if direction_x else 'waiting'
	else:
		if velocity.y < 0:
			$AnimatedSprite2D.animation = 'jump'
		else:
			$AnimatedSprite2D.animation = 'fall'

	$AnimatedSprite2D2.flip_h = direction_x < 0
	if is_on_floor():
		$AnimatedSprite2D2.animation = 'walking' if direction_x else 'waiting'
	else:
		if velocity.y < 0:
			$AnimatedSprite2D2.animation = 'jump'
		else:
			$AnimatedSprite2D2.animation = 'fall'

	$AnimatedSprite2D3.flip_h = direction_x < 0
	if is_on_floor():
		$AnimatedSprite2D3.animation = 'walking' if direction_x else 'waiting'
	else:
		if velocity.y < 0:
			$AnimatedSprite2D3.animation = 'jump'
		else:
			$AnimatedSprite2D3.animation = 'fall'

	$AnimatedSprite2D4.flip_h = direction_x < 0
	if is_on_floor():
		$AnimatedSprite2D4.animation = 'walking' if direction_x else 'waiting'
	else:
		if velocity.y < 0:
			$AnimatedSprite2D4.animation = 'jump'
		else:
			$AnimatedSprite2D4.animation = 'fall'

	$AnimatedSprite2D5.flip_h = direction_x < 0
	if is_on_floor():
		$AnimatedSprite2D5.animation = 'walking' if direction_x else 'waiting'
	else:
		if velocity.y < 0:
			$AnimatedSprite2D5.animation = 'jump'
		else:
			$AnimatedSprite2D5.animation = 'fall'

	if Global.parts_collected <= 2 and Global.parts_collected != 0:
		$AnimatedSprite2D2.visible = false
		$AnimatedSprite2D.visible = true
	elif Global.parts_collected == 3:
		$AnimatedSprite2D.visible = false
		$AnimatedSprite2D3.visible = true
	elif Global.parts_collected == 4:
		$AnimatedSprite2D3.visible = false
		$AnimatedSprite2D4.visible = true
	elif Global.parts_collected == 5:
		$AnimatedSprite2D4.visible = false
		$AnimatedSprite2D5.visible = true
