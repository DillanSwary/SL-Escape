extends Node2D

@export var scene = ""

func _ready() -> void:
	get_tree().current_scene = self
	Global.play_bg_music()

func change_scene():
	get_tree().change_scene_to_file(scene)

func _on_mask_part_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		$"Mask/Mask-Part/AudioStreamPlayer".play()

func _on_wires_part_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		Global.parts_collected += 1
		$Wires.queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		$Player.global_position = Reborn.sp

func _on_level_2_body_entered(_body: Node2D) -> void:
	call_deferred("change_scene")

func _on_audio_stream_player_finished() -> void:
	Global.parts_collected += 1
	$Mask.queue_free()

func _process(_delta: float) -> void:
	if Global.enemy_hit == true:
		$Player.global_position = Reborn.sp
		Global.enemy_hit = false
	$Player/Camera/Label.text = 'Parts Collected = ' + str(Global.parts_collected)
