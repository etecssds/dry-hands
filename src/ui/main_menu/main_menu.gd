class_name MainMenu
extends Control

@export_category("Objects")
@export var _version: StringName = "res://ui/main_menu/version.txt"
@export var _credits: StringName = "res://ui/main_menu/credits.txt"

@onready var VersionLabel: Label = $Footer/Version
@onready var CreditsLabel: Label = $Credits/VBoxContainer/Credits
@onready var audioPlayer: AudioStreamPlayer = $click


func _ready() -> void:
	VersionLabel.text = "Versão " + FileAccess.get_file_as_string(_version).strip_edges()
	CreditsLabel.text = FileAccess.get_file_as_string(_credits).strip_edges()
	$LogoMenuVBox/ButtonsContainer/Buttons/Play.grab_focus()


func _on_play_pressed() -> void:
	audioPlayer.play()
	await audioPlayer.finished
	get_tree().change_scene_to_file("res://levels/level1/level1.tscn")
	

#func _on_exit_pressed() -> void:
	#audioPlayer.play()
	#await audioPlayer.finished
	#get_tree().quit()
	#

func _on_credits_button_pressed() -> void:
	audioPlayer.play()
	await audioPlayer.finished
	$Credits/CreditsTransition.play("fade_in")
	$Credits/VBoxContainer/CreditsTitle/QuitCreditsButton.grab_focus()
	

func _on_quit_credits_button_pressed() -> void:
	audioPlayer.play()
	await audioPlayer.finished
	$Credits/CreditsTransition.play("fade_out")
	$LogoMenuVBox/ButtonsContainer/Buttons/Play.grab_focus()
	

func _on_settings_button_pressed() -> void:
	pass # TODO: Settings UI
