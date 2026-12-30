extends Node3D

@export var display_name: String = "Scout"
@export var tint: Color = Color(0.94, 0.62, 0.25)
@export var speed: float = 1.6
@export var pause_seconds: float = 0.5
@export var route: PackedVector3Array = PackedVector3Array()

var walking: bool = false
var points: PackedVector3Array = PackedVector3Array()
var next_point: int = 0
var pause_left: float = 0.0

func _ready() -> void:
	for point in route:
		points.append(to_global(point))
	$Nameplate.text = display_name
	var material := StandardMaterial3D.new()
	material.albedo_color = tint
	$Visual/Body.material_override = material
	$Visual/Head.material_override = material

func _physics_process(delta: float) -> void:
	walking = false
	if points.size() < 2 or speed <= 0.0:
		return
	if pause_left > 0.0:
		pause_left -= delta
		return
	var target: Vector3 = points[next_point]
	var direction: Vector3 = target - global_position
	if direction.length() <= speed * delta:
		global_position = target
		next_point = (next_point + 1) % points.size()
		pause_left = maxf(pause_seconds, 0.0)
		return
	walking = true
	global_position = global_position.move_toward(target, speed * delta)
	direction.y = 0.0
	if direction.length_squared() > 0.0001:
		$Visual.look_at($Visual.global_position + direction, Vector3.UP)
