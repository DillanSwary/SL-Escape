extends Node2D

@export var scene = ""

func _ready() -> void:
	get_tree().current_scene = self
	Global.parts_collected = 0
	Global.boss_health = 15
	Global.player_health = 3
	Global.true_ending = true
	SaveLoad._save()
	Global.play_ending_music()

func change_scene():
	get_tree().change_scene_to_file(scene)

func apply_gravity(_delta):
	$CharacterBody2D.velocity.y = 150
	
func _physics_process(delta: float) -> void:
	apply_gravity(delta)
	$CharacterBody2D.move_and_slide()
	if Input.is_action_just_pressed("confirm"):
		change_scene()
	$Label3.text = 'PARTS COLLECTED = ' + str(Global.parts_collected)
