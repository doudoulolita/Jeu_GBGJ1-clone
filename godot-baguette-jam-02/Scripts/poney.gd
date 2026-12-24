extends CharacterBody3D

@onready var player = get_parent().get_node("Player")

@onready var deplace_poney: AnimationPlayer = $AnimationPlayer_poney
@onready var anim_poney: AnimationPlayer = $poney_07/AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:	
	# Lance les animations selon le score.
	if(player.score==0):
		print(player.score)
		deplace_poney.play("poney_deplacement")
		anim_poney.play("poney_marche")
	elif(player.score == 1):
			anim_poney.pause()
			deplace_poney.pause()
