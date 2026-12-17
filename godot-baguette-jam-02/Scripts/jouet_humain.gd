extends CharacterBody3D

@onready var player = get_parent().get_node("Player")

@onready var anim_bonhomme: AnimationPlayer = $AnimationPlayer3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	if(player.score==0):
		print("script poney")
		print(player.score)
		anim_bonhomme.play("bonhomme_deplacement")
	else:
		if(player.score == 2):
			anim_bonhomme.pause()
