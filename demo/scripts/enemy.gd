extends CharacterBody3D
var health := 60
var label: Label3D
func _ready():
    add_to_group("training_dummy")
    var monkey := preload("res://monkey.glb").instantiate()
    monkey.scale = Vector3.ONE * 0.75
    add_child(monkey)
    var mat := StandardMaterial3D.new(); mat.albedo_color = Color(0.35,0.12,0.05)
    var mesh := MeshInstance3D.new(); var sphere := SphereMesh.new(); sphere.radius=0.28; sphere.height=0.56; mesh.mesh=sphere; mesh.material_override=mat; mesh.position=Vector3(0,1.1,-1.0); add_child(mesh)
    label=Label3D.new(); label.text="璁粌鍋囦汉 60"; label.position=Vector3(0,3.4,0); label.modulate=Color(1,0.8,0.7); add_child(label)
func take_hit(amount):
    health=max(0,health-amount); label.text="璁粌鍋囦汉 %d" % health
    var tween=create_tween(); tween.tween_property(self,"position",position+Vector3(0,0,0.35),0.08); tween.tween_property(self,"position",position,0.16)
    if health==0: label.text="璁粌鍋囦汉 宸插嚮鍊?

