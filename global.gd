extends Node

var parts_collected: int = 0
var boss_health: int = 15
var secret: int = 0
var bad_ending = false
var true_ending = false
var player_health = 3
var enemy_hit = false

@onready var bg_music: AudioStreamPlayer = $BG_Music
@onready var boss_music: AudioStreamPlayer = $Boss_Music
@onready var ending_music: AudioStreamPlayer = $Ending_Music

func _ready() -> void:
	SaveLoad._load()

func play_bg_music():
	bg_music.play()
	ending_music.stop()
	boss_music.stop()

func play_boss_music():
	boss_music.play()
	ending_music.stop()
	bg_music.stop()

func play_ending_music():
	ending_music.play()
	bg_music.stop()
	boss_music.stop()

func stop_music():
	ending_music.stop()
	bg_music.stop()
	boss_music.stop()
