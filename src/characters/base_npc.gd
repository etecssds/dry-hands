extends CharacterBody2D

@export var move_speed: float = 0.33
@export var player_node: CharacterBody2D = null

@onready var _animation: AnimationPlayer = $Animation

var _moving: bool = false


#func _ready() -> void:
	#if player_node:
		#player_node.player_did_a_move.connect(_move)

func _physics_process(_delta: float) -> void:
	_move()


func _move() -> void:
	var pos_y: float = self.global_position.y
	var player_y: float = player_node.global_position.y
	var target: float = player_y - BaseLevel.TILE_SIZE
	
	if not _moving and player_node.direction != Vector2.UP:
		_animation.play("idle_up")
	
	if _moving or player_y > pos_y:
		return
		
		
		
	if target < pos_y:
		_moving = true
		
		var go_to: Vector2 = Vector2(global_position.x, target)
		
		var tween: Tween = create_tween()
		tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
		tween.tween_property(self, "global_position", go_to, move_speed)
		tween.tween_callback(_not_moving)
		
		_animation.play("walk_up")


func _not_moving() -> void:
	_moving = false
