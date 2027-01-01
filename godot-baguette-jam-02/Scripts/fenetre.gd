extends StaticBody3D

@onready var  poney = get_parent().get_node("Poney")
@onready var anim_fenetre: AnimationPlayer = $fenetre_bas2/AnimationPlayer

var window_near: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if(window_near == true):
		anim_fenetre.pause()
		$fenetre_bas2.position.y = 50
	else : 
		anim_fenetre.play("fenetre-basAction")
		$fenetre_bas2.position.y = 0
