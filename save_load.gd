extends Node

const save_location = "user://GameData.json"
var contents_to_save: Dictionary = {
	"bad": false,
	"good": false,
	"secret": 0
}

func _save():
	contents_to_save["bad"] = Global.bad_ending
	contents_to_save["good"] = Global.true_ending
	contents_to_save["secret"] = Global.secret
	var jsond = JSON.stringify(contents_to_save)
	var file = FileAccess.open(save_location, FileAccess.WRITE)
	file.store_string(jsond)
	file.close()

func _load():
	if FileAccess.file_exists(save_location):
		var file = FileAccess.open(save_location, FileAccess.READ)
		var data = JSON.parse_string(file.get_as_text())
		if data.has("bad"):
			Global.bad_ending = data["bad"]
		if data.has("good"):
			Global.true_ending = data["good"]
		if data.has("secret"):
			if data["secret"] >= 11:
				Global.secret = data["secret"]
