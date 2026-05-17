extends TextureButton

@onready var main_game: Control = $"../.."
@onready var turn_label: Label = $"../../TurnLabel"

var result = "empty"

var circle = preload("res://circle.png")
var cross = preload("res://cross.png")

signal checkWin

func _ready() -> void:
	pass 



func _process(delta: float) -> void:
	pass


func _on_button_down() -> void:
	if main_game.turn == "player_cross":
		turn_label.text = "TURN: O"
		disabled = true
		texture_disabled = cross
		main_game.turn = "player_circle"
		result = "x"
		checkWin.emit()
	elif main_game.turn == "player_circle":
		turn_label.text = "TURN: X"
		disabled = true
		texture_disabled = circle
		main_game.turn = "player_cross"
		result = "o"
		checkWin.emit()
