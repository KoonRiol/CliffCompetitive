#> riol.assets:core/weapon/002.spear/skill/2/geyser/jump
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/duration/_
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/attack/loop

    # 落下ダメージ対策
    tag @s add riol.cc.fallprotect
    attribute @s fall_damage_multiplier modifier add riol_api:explode_fall_damage -1 add_multiplied_total
    attribute @s gravity modifier add riol_api:explode_fall_gravity 0.2 add_multiplied_total

    data modify storage pl_impulse: in.velocity set value 0.8f
    execute rotated 0 -90 run function pl_impulse:motion
    data remove storage pl_impulse: in.velocity

    function #oh_my_dat:please
    execute if entity @s[tag=!riol.cc.002_WaterSpear.skill1.jump_absorption] if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}] run tag @s add riol.cc.002_WaterSpear.skill2.jump
    execute if entity @s[tag=!riol.cc.002_WaterSpear.skill1.jump_absorption] if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}] at @s run function riol.assets:core/weapon/002.spear/skill/1/in_ultimate/jump