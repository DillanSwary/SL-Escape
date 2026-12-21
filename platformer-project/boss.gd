extends Node2D

func _ready() -> void:
	add_to_group('boss')

func _physics_process(delta: float) -> void:
	$"..".progress_ratio = move_toward($"..".progress_ratio, 1.01, delta/10)
	if Global.boss_health <= 4:
		if Global.boss_health > 0:
			$AnimatedSprite2D.animation = 'low_health'
		else:
			$AnimatedSprite2D.animation = 'death'
			$Timer.one_shot = true
			$Timer.start()
			if $Timer.time_left == 1.5:
				$AudioStreamPlayer.play()
				$Sprite2D.visible = true
				$Sprite2D2.visible = true
				$Sprite2D3.visible = true
				$Sprite2D4.visible = true
				$Sprite2D5.visible = true
