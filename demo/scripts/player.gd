extends CharacterBody3D

@export var speed := 5.0
@export var jump_velocity := 7.0
var gravity := 18.0
var attack_cooldown := 0.0
var health := 100
var model: Node3D
var punch_flash: MeshInstance3D
var arm_l: Node3D
var arm_r: Node3D

func _ready():
    model = preload("res://monkey.glb").instantiate()
    model.scale = Vector3.ONE * 0.75
    model.rotation_degrees.y = 180.0
    add_child(model)
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color(1.0, 0.3, 0.12)
    punch_flash = MeshInstance3D.new()
    var box := BoxMesh.new(); box.size = Vector3(0.45, 0.45, 0.9)
    punch_flash.mesh = box; punch_flash.material_override = mat
    punch_flash.position = Vector3(0, 1.9, -1.0); punch_flash.visible = false
    add_child(punch_flash)

func _physics_process(delta):
    if not is_on_floor(): velocity.y -= gravity * delta
    if Input.is_action_just_pressed("jump") and is_on_floor(): velocity.y = jump_velocity
    var input_vec := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var dir := Vector3(input_vec.x, 0, input_vec.y)
    velocity.x = move_toward(velocity.x, dir.x * speed, 20.0 * delta)
    velocity.z = move_toward(velocity.z, dir.z * speed, 20.0 * delta)
    if Input.is_action_just_pressed("punch_left") or Input.is_action_just_pressed("punch_right"):
        _punch()
    if Input.is_action_just_pressed("reset_demo"): get_tree().reload_current_scene()
    move_and_slide()
    global_position.x = clamp(global_position.x, -5.5, 5.5)
    global_position.z = clamp(global_position.z, -3.0, 3.0)
    attack_cooldown = max(0.0, attack_cooldown - delta)
    if punch_flash.visible and attack_cooldown <= 0.0: punch_flash.visible = false

func _punch():
    if attack_cooldown > 0.0: return
    attack_cooldown = 0.28
    punch_flash.visible = true
    var tween := create_tween(); tween.tween_property(punch_flash, "scale", Vector3(1.3,1.3,1.3), 0.08); tween.tween_property(punch_flash, "scale", Vector3.ONE, 0.16)
    var arm := arm_l if Input.is_action_pressed("punch_left") else arm_r
    if arm:
        var arm_tween := create_tween()
        arm_tween.tween_property(arm, "rotation_degrees", Vector3(-55,0,0), 0.08)
        arm_tween.tween_property(arm, "rotation_degrees", Vector3.ZERO, 0.20)
    var enemy := get_tree().get_first_node_in_group("training_dummy")
    if enemy and global_position.distance_to(enemy.global_position) < 2.8:
        enemy.take_hit(12)

