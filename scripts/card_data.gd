extends Resource

class_name CardData

enum TargetType { SINGLE_ENEMY, ALL_ENEMIES, RANDOM_ENEMIES, PLAYER }
enum Effect { Damage, Defense, Status }
enum Debuff { Poison, Vulnerable, Weak, None }
enum Buff { PowerUp, DefenseUp, None }
enum Status { Debuff, Buff, None }

@export var damage: int = 0
@export var target_type: TargetType = TargetType.SINGLE_ENEMY
@export var status: Status = Status.None
@export var buff: Buff = Buff.None
@export var debuff: Debuff = Debuff.None
@export var sprite_path: String = ""
