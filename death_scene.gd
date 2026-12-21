extends Control

@export var scene = ""

func _ready() -> void:
	get_tree().current_scene = self
	Global.parts_collected = 0
	Global.boss_health = 15
	Global.player_health = 3
	SaveLoad._save()

func change_scene():
	get_tree().change_scene_to_file(scene)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("confirm"):
		change_scene()
