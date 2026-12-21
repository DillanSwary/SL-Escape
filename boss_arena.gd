extends Node2D

@export var scene = ""
@export var scene_t = ""

func _ready() -> void:
	get_tree().current_scene = self
	Global.play_boss_music()

func change_scene():
	get_tree().change_scene_to_file(scene)

func change_scene_2():
	get_tree().change_scene_to_file(scene_t)

func _on_shock_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		if $ShockCooldown.time_left == 0:
			Global.boss_health -= 1
			$AudioStreamPlayer.play()
			$ShockCooldown.start()

func _on_shock_2_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		if $ShockCooldown.time_left == 0:
			Global.boss_health -= 1
			$AudioStreamPlayer.play()
			$ShockCooldown.start()

func _process(_delta: float) -> void:
	if Global.boss_health > 0:
		if $Attack_Cooldown.time_left > 1:
			$Marker2D.global_position = $Player.global_position
		elif $Attack_Cooldown.time_left <= 1 and $Attack_Cooldown.time_left > 0.1:
			$Area2D.global_position = $Marker2D.global_position
			$Marker2D/PointLight2D.visible = true
		elif $Attack_Cooldown.time_left <= 0.1:
			$Area2D.visible = true
			$Area2D/CollisionShape2D.disabled = false
			$Area2D/Attack_Length.start()
			$Marker2D/PointLight2D.visible = false
			$Attack.play(.46)
		if $Area2D/Attack_Length.time_left <= 0.01:
			$Area2D.visible = false
			$Area2D/CollisionShape2D.disabled = true
			$Area2D/Attack_Length.stop()
	else:
		$Area2D.visible = false
		$Area2D/CollisionShape2D.disabled = true
		$Area2D/Attack_Length.stop()
		$Marker2D/PointLight2D.visible = false
	if Global.player_health <= 0:
		call_deferred("change_scene_2")

func _physics_process(_delta: float) -> void:
	if Global.boss_health <= 0: 
		await get_tree().create_timer(3.0).timeout
		$Ending/CollisionShape2D.disabled = false

func _on_ending_body_entered(_body: Node2D) -> void:
	call_deferred("change_scene")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		Global.player_health -= 1
