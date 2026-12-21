extends Node2D

@export var scene = ""
@export var scene_t = ""

func _ready() -> void:
	get_tree().current_scene = self
	if Global.parts_collected >= 5:
		$Secret/CollisionShape2D.disabled = true

func change_scene():
	get_tree().change_scene_to_file(scene)

func change_scene_2():
	get_tree().change_scene_to_file(scene_t)

func _on_fall_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		$Player.global_position = Reborn.sp

func _on_secret_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		$Player.global_position = Reborn.sp

func _on_boss_body_entered(_body: Node2D) -> void:
	call_deferred("change_scene")

func _on_doors_body_entered(_body: Node2D) -> void:
	call_deferred("change_scene_2")

func _process(_delta: float) -> void:
	if Global.enemy_hit == true:
		$Player.global_position = Reborn.sp
		Global.enemy_hit = false
	$Player/Camera/Label.text = 'Parts Collected = ' + str(Global.parts_collected)
