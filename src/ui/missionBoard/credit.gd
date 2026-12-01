class_name  Credits
extends Node2D


@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	GlobalInventory.Finisher.connect(func open_credits()->void:animation_player.play("fade_in"))
	
