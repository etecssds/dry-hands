class_name Level2
extends BaseLevel

var in_crianca_dialog: bool = false
var in_sinha_dialog: bool = false
var interagible: bool = true
var quit_home: bool = false
var in_crianca1_dialog: bool = false
var in_sinha2_dialog: bool = false

@onready var camera_2d: Camera2D = $Fabiano/Camera2D
@onready var pickup_layer: CanvasLayer = $Fabiano/pickupLayer
@onready var fabiano: BaseCharacter = $Fabiano
@onready var inventory_ui: Control = $SceneLayer/InventoryUi


func _ready() -> void:
	super()
	GlobalInventory.scene = 2
	inventory_ui.visible = false

func _input(event: InputEvent) -> void:
	super(event)
	if event.is_action_pressed("interact") and in_crianca_dialog and interagible :
		open_dialog("res://ui/dialog/dialogs/sinais.json")
		interagible = false
			
	if event.is_action_pressed("interact") and in_sinha_dialog and interagible :
		open_dialog("res://ui/dialog/dialogs/intro2.json")
		interagible = false
		
	if event.is_action_pressed("interact") and quit_home and interagible:
		fabiano.global_position = Vector2((-4*16) +8, (16 * -13) +8)
		interagible = false
		quit_home = false
	
	if event.is_action_pressed("interact") and in_crianca1_dialog and interagible :
		open_dialog("res://ui/dialog/dialogs/rotina.json")
		interagible = false
		
	if event.is_action_pressed("interact") and in_sinha2_dialog and interagible :
		open_dialog("res://ui/dialog/dialogs/falicidade-e-tristeza.json")
		interagible = false	
		
func _on_sinha_body_entered(body: Node2D) -> void:
	if interagible:
		if body.is_in_group("character"):
			in_sinha_dialog = true
			pickup_layer.visible = true
		
func _on_crianca_body_entered(body: Node2D) -> void:
	if body.is_in_group("character"):
		in_crianca_dialog = true
		pickup_layer.visible = true


func _on_sinha_body_exited(body: Node2D) -> void:
	if body.is_in_group("character"):
		in_sinha_dialog = false
		pickup_layer.visible = false
		interagible = true
		

func _on_crianca_body_exited(body: Node2D) -> void:
	if body.is_in_group("character"):
		in_crianca_dialog = false
		pickup_layer.visible = false
		interagible = true


func _on_return_body_entered(body: Node2D) -> void:
	if body.is_in_group("character"):
		pickup_layer.visible = true
		quit_home = true
	

func _on_return_body_exited(body: Node2D) -> void:
	if body.is_in_group("character"):
		pickup_layer.visible = false
		quit_home = false
		interagible = true


func _on_crianca_1_body_exited(body: Node2D) -> void:
	if body.is_in_group("character"):
		in_crianca1_dialog = false
		pickup_layer.visible = false
		interagible = true

func _on_crianca_1_body_entered(body: Node2D) -> void:
	if body.is_in_group("character"):
		in_crianca1_dialog = true
		pickup_layer.visible = true


func _on_sinha_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("character"):
		in_sinha2_dialog = true
		pickup_layer.visible = true


func _on_sinha_2_body_exited(body: Node2D) -> void:
	pass # Replace with function body.
	if body.is_in_group("character"):
		in_sinha2_dialog = false
		pickup_layer.visible = false
		interagible = true
