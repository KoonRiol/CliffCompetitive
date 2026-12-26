#> riol.assets:core/ui/custom_effects/_
#
#
#
# @within function riol.assets:core/ui/_

### UIに表示

# 上昇系
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"defenseBoost"}] run function riol.assets:core/ui/custom_effects/basic/defense_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"attackDamage",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/attack_damage_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"normalAttack_attackDamage",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/attack_damage_normal_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"damageBoost",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/damage_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"normalAttack_damageBoost",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/damage_normal_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"skill_damageBoost",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/damage_skill_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"ultimate_damageBoost",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/damage_ultimate_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"dot_damageBoost",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/damage_dot_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"defenseBreak",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"normalAttack_defenseBreak",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_normal_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"skill_defenseBreak",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_skill_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"ultimate_defenseBreak",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_ultimate_up
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"dot_defenseBreak",Sgn:1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_dot_up

# 特殊
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"damageMitigation"}] run function riol.assets:core/ui/custom_effects/basic/damage_mitigation
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"lowGravity"}] run function riol.assets:core/ui/custom_effects/special/low_gravity
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}] run function riol.assets:core/ui/custom_effects/special/spear/fluctuation/_
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"water_enhance_skill"}] run function riol.assets:core/ui/custom_effects/special/spear/enhance_skill
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"whirlWind"}] run function riol.assets:core/ui/custom_effects/special/wind/whirlwind
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"receivedDamage"}] run function riol.assets:core/ui/custom_effects/basic/received_damage
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"waterDebuff"}] run function riol.assets:core/ui/custom_effects/special/water_debuff

# 減少系
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"defenseDown"}] run function riol.assets:core/ui/custom_effects/basic/defense_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"attackDamage",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/attack_damage_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"normalAttack_attackDamage",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/attack_damage_normal_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"damageBoost",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/damage_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"normalAttack_damageBoost",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/damage_normal_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"skill_damageBoost",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/damage_skill_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"ultimate_damageBoost",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/damage_ultimate_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"dot_damageBoost",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/damage_dot_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"defenseBreak",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"normalAttack_defenseBreak",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_normal_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"skill_defenseBreak",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_skill_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"ultimate_defenseBreak",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_ultimate_down
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"dot_defenseBreak",Sgn:-1f}] run function riol.assets:core/ui/custom_effects/basic/defense_break_dot_down