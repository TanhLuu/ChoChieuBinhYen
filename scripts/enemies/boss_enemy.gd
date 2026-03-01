class_name BossEnemy
extends GangEnemy

const BOSS_TEX_OVERLORD := preload("res://assets/art/hub/npc_vendor.svg")
const BOSS_TEX_WARLORD := preload("res://assets/art/hub/npc_oldman.svg")
const BOSS_TEX_SHADOW := preload("res://assets/art/hub/npc_female_vendor.svg")

var _idle_tween: Tween


func _ready() -> void:
	super._ready()
	_apply_boss_visual_profile()
	_start_idle_boss_animation()


func configure_profile(profile: Dictionary) -> void:
	super.configure_profile(profile)
	if is_inside_tree():
		_apply_boss_visual_profile()
		_start_idle_boss_animation()


func _apply_boss_visual_profile() -> void:
	if sprite == null:
		return

	match role_id:
		"boss_overlord":
			if profile_texture == null:
				sprite.texture = BOSS_TEX_OVERLORD
		"boss_warlord":
			if profile_texture == null:
				sprite.texture = BOSS_TEX_WARLORD
		"boss_shadow":
			if profile_texture == null:
				sprite.texture = BOSS_TEX_SHADOW
		_:
			if profile_texture == null:
				sprite.texture = BOSS_TEX_OVERLORD

	sprite.scale = Vector2.ONE * 1.16
	sprite.modulate = Color(1.2, 0.92, 1.35, 1.0)
	_configure_boss_aura()


func _start_idle_boss_animation() -> void:
	if sprite == null:
		return
	if _idle_tween != null:
		_idle_tween.kill()

	var base_scale: Vector2 = sprite.scale
	_idle_tween = create_tween()
	_idle_tween.set_loops()
	_idle_tween.tween_property(sprite, "scale", base_scale * 1.1, 0.55)
	_idle_tween.parallel().tween_property(sprite, "rotation", 0.06, 0.55)
	_idle_tween.tween_property(sprite, "scale", base_scale * 0.96, 0.55)
	_idle_tween.parallel().tween_property(sprite, "rotation", -0.06, 0.55)


func _configure_boss_aura() -> void:
	if _vfx_particles == null:
		return
	_vfx_particles.amount = 48
	_vfx_particles.lifetime = 0.8
	_vfx_particles.speed_scale = 1.25
	_vfx_particles.scale_amount_min = 0.55
	_vfx_particles.scale_amount_max = 1.95
	_vfx_particles.spread = 230.0
	_vfx_particles.modulate = Color(1.0, 0.55, 1.0, 1.0)
