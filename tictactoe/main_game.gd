extends Control

@onready var grid_container: GridContainer = $GridContainer

@onready var end_screen: TextureRect = $EndScreen
@onready var win_label: Label = $EndScreen/WinLabel
@onready var restart_button: Button = $EndScreen/RestartButton

@onready var turn_label: Label = $TurnLabel

var turn = "player_cross"

var button_list
var temp_check_list = []

func _ready() -> void:
	button_list = grid_container.get_children()
	for button in button_list:
		button.checkWin.connect(on_checkWin)



func _process(delta: float) -> void:
	pass

func on_checkWin():
	temp_check_list.append(".")
	if temp_check_list.size() == 9:
		win("Nobody")
	
	conditions_compare("x")
	conditions_compare("o")

func conditions_compare(xo):
	# rows
	if button_list[0].result == xo and button_list[1].result == xo and button_list[2].result == xo:
		win(xo)
	if button_list[3].result == xo and button_list[4].result == xo and button_list[5].result == xo:
		win(xo)
	if button_list[6].result == xo and button_list[7].result == xo and button_list[8].result == xo:
		win(xo)
	#cols
	if button_list[0].result == xo and button_list[3].result == xo and button_list[6].result == xo:
		win(xo)
	if button_list[1].result == xo and button_list[4].result == xo and button_list[7].result == xo:
		win(xo)
	if button_list[2].result == xo and button_list[5].result == xo and button_list[8].result == xo:
		win(xo)
	#diagonal
	if button_list[0].result == xo and button_list[4].result == xo and button_list[8].result == xo:
		win(xo)
	if button_list[2].result == xo and button_list[4].result == xo and button_list[6].result == xo:
		win(xo)

func win(winner):
	end_screen.show()
	win_label.text = str(winner).to_upper() + " WIN!"
	turn_label.text = ""

func _on_button_button_down() -> void:
	get_tree().reload_current_scene()
