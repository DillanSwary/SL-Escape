extends CharacterBody2D

var direction_x: float
var direction = Vector2.RIGHT
var speed = 70
@export var gravity := 980

func _ready() -> void:
	add_to_group('enemy')

func _on_stomp_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		speed = 0
		Global.secret += 1
		animation_death()

func animation_death():
	$AnimatedSprite2D.play("death")
	await $AnimatedSprite2D.animation_finished
	queue_free()

func apply_gravity(delta):
	velocity.y += gravity * delta

func _physics_process(delta: float) -> void:
	velocity.x = direction.x * speed
	if not $AnimatedSprite2D/RayCastDown.is_colliding():
		if direction.x == 1:
			direction = Vector2.LEFT
			$AnimatedSprite2D.scale.x = -.25
		else:
			direction = Vector2.RIGHT
			$AnimatedSprite2D.scale.x = .25
	apply_gravity(delta)
	move_and_slide()

func _on_collision_area_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		Global.enemy_hit = true
