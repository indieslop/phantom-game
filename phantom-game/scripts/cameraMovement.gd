extends Camera3D

var posOffsetPower = (.1 * Vector2(1, -0.5625)) # -0.5625 (9/16) cause the resolution is 16:9 and the height needs to move less cause both X and Y are in a scale of -1 to 1
var rotOffsetPower = Vector2(-13, -13)

var ogPos : Vector3
var ogRot : Vector3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ogPos = global_position
	ogRot = global_rotation_degrees


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var mousePos = Vector2(DisplayServer.mouse_get_position())
	var monitorResolution = Vector2(DisplayServer.screen_get_size())
	var mouseScale = (mousePos - monitorResolution / 2) / (monitorResolution / 2)
	mouseScale = clamp(mouseScale, Vector2(-1, -1), Vector2(1, 1))
	
	if true:
		global_position.x = ogPos.x + mouseScale.x * posOffsetPower.x
		global_position.y = ogPos.y + mouseScale.y * posOffsetPower.y
	
		global_rotation_degrees.x = ogRot.x + mouseScale.y * rotOffsetPower.y
		global_rotation_degrees.y = ogRot.y + mouseScale.x * rotOffsetPower.x
