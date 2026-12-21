extends Node2D

@export var scene = ""

func _ready() -> void:
	get_tree().current_scene = self

func change_scene():
	get_tree().change_scene_to_file(scene)

func _on_fall_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		$Player.global_position = Reborn.sp

func _on_level_3_body_entered(_body: Node2D) -> void:
	call_deferred("change_scene")

func _on_funtime_f_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		$FuntimeFox/FuntimeF/fox.play()

func _on_funtime_b_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		$FuntimeBear/FuntimeB/bear.play()

func _on_fox_finished() -> void:
	Global.parts_collected += 1
	$FuntimeFox.queue_free()

func _on_bear_finished() -> void:
	Global.parts_collected += 1
	$FuntimeBear.queue_free()

func _on_ballora_finished() -> void:
	Global.parts_collected += 1
	$Ballora.queue_free()

func _on_ballora_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		$Ballora/Ballora/Ballora.play()

func _process(_delta: float) -> void:
	if Global.enemy_hit == true:
		$Player.global_position = Reborn.sp
		Global.enemy_hit = false
	$Player/Camera/Label.text = 'Parts Collected = ' + str(Global.parts_collected)
