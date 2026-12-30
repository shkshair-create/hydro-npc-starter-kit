extends Node3D

@export var sample_only: bool = false
const NPC = preload("res://PatrolNPC.tscn")

func _ready() -> void:
	var camera := Camera3D.new()
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = 14.0
	add_child(camera)
	camera.position = Vector3(9, 14, 15)
	camera.look_at(Vector3.ZERO)
	camera.make_current()
	var light := DirectionalLight3D.new()
	light.rotation_degrees = Vector3(-65, -30, 0)
	light.light_energy = 1.4
	light.shadow_enabled = true
	add_child(light)
	box(Vector3(0, -0.15, 0), Vector3(17, 0.3, 11), Color(0.23, 0.28, 0.34))
	var lane_count := 1 if sample_only else 3
	var labels := ["Scout", "Courier", "Caretaker"]
	var colors := [Color("efad50"), Color("55d9b7"), Color("a399fe")]
	for i in range(lane_count):
		var x := 0.0 if sample_only else float(i - 1) * 5.2
		box(Vector3(x, 0.005, 0), Vector3(4.5, 0.01, 7.8), Color(0.34, 0.40, 0.47))
		var start := Vector3(x - 1.65, 0.02, -3.1)
		var route := PackedVector3Array([Vector3.ZERO, Vector3(3.3, 0, 0), Vector3(3.3, 0, 6.2), Vector3(0, 0, 6.2)])
		for point in route:
			box(start + point, Vector3(0.2, 0.03, 0.2), colors[i])
		var npc = NPC.instantiate()
		npc.position = start
		npc.display_name = labels[i]
		npc.tint = colors[i]
		npc.speed = 1.45 + float(i) * 0.35
		npc.route = route
		add_child(npc)
	var hud := Label.new()
	hud.position = Vector2(20, 15)
	hud.text = "HYDRO  /  " + ("ONE-NPC SAMPLE" if sample_only else "NPC PATROL DEMO")
	var overlay := CanvasLayer.new()
	add_child(overlay)
	overlay.add_child(hud)

func box(at: Vector3, size: Vector3, color: Color) -> void:
	var instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	instance.mesh = mesh
	instance.material_override = material
	instance.position = at
	add_child(instance)
