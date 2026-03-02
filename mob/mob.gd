extends CharacterBody3D

@export var speed: float = 4.5
@export var jump_strength: float = 5
@onready var player: CharacterBody3D = $"../Player"
@onready var climb_ray: RayCast3D = $ClimbRay
@onready var map: Node3D = $"../Map"
var apply_gravity = true

func _ready() -> void:
	print(player)
	apply_gravity = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and apply_gravity:
		velocity += get_gravity() * delta
		
	# get direction to player, set its y to 0, move to it and look to it
	var dir = (player.global_position - self.global_position).normalized()
	velocity.x = dir.x * speed
	velocity.z = dir.z * speed
	var look_at_dir = Vector3(dir.x, 0, dir.z)
	look_at(self.global_position + look_at_dir)	
	
	# climb logic
	# if vertical diff b/w player and mob is greater than 0.5 and mob is floored
	if (player.global_position.y - self.global_position.y) > 0.5 and is_on_floor():
		if climb_ray.is_colliding() and map.is_ancestor_of(climb_ray.get_collider()):
			apply_gravity = false
			velocity.y = jump_strength
	elif (player.global_position.y - self.global_position.y) <= 0:
		apply_gravity = true

	move_and_slide()
