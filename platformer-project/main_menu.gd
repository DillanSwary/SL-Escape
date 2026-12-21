extends Control

@export var scene = ""
var secret_trophy = false


func _ready() -> void:
	get_tree().current_scene = self
	Global.stop_music()
	if Global.secret >= 11:
		secret_trophy = true
		Global.secret = 0
	else:
		Global.secret = 0
	if secret_trophy == true:
		$MakebeadSpriteSheet64x642f2.visible = true
	if Global.bad_ending == true:
		$MakebeadSpriteSheet32x321f.visible = true
	if Global.true_ending == true:
		$MakebeadSpriteSheet96x961f.visible = true

func change_scene():
	get_tree().change_scene_to_file(scene)

func _on_button_pressed() -> void:
	if Global.secret < 11:
		Global.secret = 0
	change_scene()
func _on_button_2_pressed() -> void:
	Global.play_bg_music()

func _on_button_3_pressed() -> void:
	Global.play_boss_music()

func _on_button_4_pressed() -> void:
	Global.play_ending_music()

func _on_button_5_pressed() -> void:
	Global.stop_music()
