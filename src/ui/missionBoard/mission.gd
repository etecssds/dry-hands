extends Control


var danificacoesEncontradas: int = 0
var chaoArados:int =0
var animaisRecuparados: int = GlobalInventory.animals
var playerInRange: bool = false
var in_mission_1_1: bool = false
var in_mission_1_2: bool = false
var in_mission_1_3: bool = false
var in_mission_2_1: bool = false
var in_mission_2_2: bool = false
var in_mission_2_3: bool = false
var in_house: bool = false
var level_2 = Level2
var credit = Credits
var complete_mission_1: bool = false
var complete_mission_2: bool = false
var complete_mission_3: bool = false
var interagible: bool = true



@onready var mission1Text: RichTextLabel = $NinePatchRect/ScrollContainer/level2/mission1
@onready var mission2Text: RichTextLabel = $NinePatchRect/ScrollContainer/level2/mission2
@onready var mission3Text: RichTextLabel = $NinePatchRect/ScrollContainer/level2/mission3
@onready var complete: RichTextLabel = $NinePatchRect/ScrollContainer/level2/complete
@onready var mission_board: Control = $"."
@onready var level_2_text: VBoxContainer = $NinePatchRect/ScrollContainer/level2
@onready var level_1_text: VBoxContainer = $NinePatchRect/ScrollContainer/level1
@onready var camera_2d: Camera2D = $"../../Fabiano/Camera2D"
@onready var fabiano: BaseCharacter = $"../../Fabiano"
@onready var pickup_layer: CanvasLayer = $"../../Fabiano/pickupLayer"
@onready var music: AudioStreamPlayer = $"../../music"



func  _process(_delta: float) -> void:
	if GlobalInventory.scene == 1:
		mission_board.visible =true
		level_1_text.visible = true
		level_2_text.visible = false	
	elif GlobalInventory.scene == 2:
		mission_board.visible = true
		mission1Text.visible = true
		level_1_text.visible = false
		level_2_text.visible = true
	else:
		mission_board.visible = false
		level_1_text.visible = false
		level_2_text.visible = false
		
	if danificacoesEncontradas >=3:
		mission1Text.visible = false
		mission2Text.visible = true
		complete_mission_1 = true
	
	if chaoArados >=3:
		mission2Text.visible = false
		mission3Text.visible = true
		complete_mission_2 = true
		
	if animaisRecuparados >= 6:
		complete_mission_3 = true
		mission3Text.visible = false
		
	if complete_mission_1 and complete_mission_2 and complete_mission_3:
		complete.visible = true

func _input(event: InputEvent) -> void:	
	if  event.is_action_pressed("interact") and in_mission_1_1:
		danificacoesEncontradas +=1
		$"../../Mission_1_1".queue_free()
		$"../../cercaConcertada1".visible = true
		
	if event.is_action_pressed("interact") and in_mission_1_2:
		danificacoesEncontradas +=1
		$"../../Mission_1_2".queue_free()
		$"../../cercaConcertada2".visible = true
		
	if event.is_action_pressed("interact") and in_mission_1_3:
		danificacoesEncontradas +=1
		$"../../Mission_1_3".queue_free()
		$"../../cercaConcertada3".visible = true
		
	if event.is_action_pressed("interact") and in_mission_2_1:
		chaoArados +=1
		$"../../terras_aradas_1".visible = true
		$"../../Mission_2_1".queue_free()
		
	if event.is_action_pressed("interact") and in_mission_2_2:
		chaoArados +=1
		$"../../terras_aradas_2".visible = true
		$"../../Mission_2_2".queue_free()
		
	if event.is_action_pressed("interact") and in_mission_2_3:
		chaoArados +=1
		$"../../terras_aradas_3".visible = true
		$"../../Mission_2_3".queue_free()
		
	
	if event.is_action_pressed("interact") and animaisRecuparados < 6 and in_house:
		fabiano.global_position = Vector2((133*16)+12 , (6*16) -12)
		pickup_layer.visible = false
		in_house = false
		
	elif event.is_action_pressed("interact") and in_house and complete.visible:
			GlobalInventory.Finisher.emit()
			$"../../DialogLayer".visible = false
			$"../../PauseMenuLayer".visible = false
			$"..".visible = false
			$"../../MobileControlsLayer".visible = false
			pickup_layer.visible = false
			music.stop()
			music.stream = load("res://assets/music/credits.ogg")
			music.play()
			
		
func player_enter(player: Node2D):
	if player.is_in_group("character"):
		player.pickupLayer.visible = true
		return true
	return false
	
	
func player_exit(player: Node2D):
	if player.is_in_group("character"):
		player.pickupLayer.visible = false
		return true
	return false


func _on_mission_1_1_body_entered(body: Node2D) -> void:
	if player_enter(body):
		in_mission_1_1 = true


func _on_mission_1_2_body_entered(body: Node2D) -> void:
	if player_enter(body):
		in_mission_1_2 = true


func _on_mission_1_3_body_entered(body: Node2D) -> void:
	if player_enter(body):
		in_mission_1_3 = true


func _on_mission_1_1_body_exited(body: Node2D) -> void:
	if player_exit(body):
		in_mission_1_1 = false


func _on_mission_1_2_body_exited(body: Node2D) -> void:
	if player_exit(body):
		in_mission_1_2 = false


func _on_mission_1_3_body_exited(body: Node2D) -> void:
	if player_exit(body):
		in_mission_1_3 = false


func _on_mission_2_1_body_entered(body: Node2D) -> void:
	if complete_mission_1:
		if player_enter(body) :
			in_mission_2_1 = true


func _on_mission_2_1_body_exited(body: Node2D) -> void:
	if player_exit(body) :
		in_mission_2_1 = false


func _on_mission_2_2_body_entered(body: Node2D) -> void:
	if complete_mission_1:
		if player_enter(body) :
			in_mission_2_2 = true


func _on_mission_2_2_body_exited(body: Node2D) -> void:
	if player_exit(body) :
		in_mission_2_2 = false


func _on_mission_2_3_body_entered(body: Node2D) -> void:
	if complete_mission_1:
		if player_enter(body) :
			in_mission_2_3 = true


func _on_mission_2_3_body_exited(body: Node2D) -> void:
	if player_exit(body) :
		in_mission_2_3 = false


func _on_house_body_entered(body: Node2D) -> void:
		if player_enter(body):
			in_house = true
