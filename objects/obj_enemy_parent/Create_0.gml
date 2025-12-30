hit = false;

path = path_add();
alerted = false
sees_player = 0

contact_damage = 0;

max_hp = 1;
hp = 1;

enum ENEMY_STATE
{
	IDLE,
	CHASING,
	DEAD,
	SHOOTING,
	DASHING
}

state = ENEMY_STATE.IDLE
