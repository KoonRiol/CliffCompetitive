#> riol.assets:core/weapon/002.spear/skill/1/duration
#
#
# @within
#   function riol.assets:core/weapon/002.spear/tick

### スキル1の持続時間処理
    
    function #oh_my_dat:please
    scoreboard players remove @s Skill1Duration 1
    attribute @s minecraft:movement_speed modifier add riol.assets:anywhere_swim 1.2 add_multiplied_total
    attribute @s minecraft:step_height modifier add riol.assets:anywhere_swim 6 add_value
    effect give @s invisibility infinite 0 true
    particle minecraft:dust_color_transition{scale:0.5,from_color:[0.5,0.5,1],to_color:[0,0,0.5]} ~ ~1 ~ 0.2 0.5 0.2 0 5 force
    particle minecraft:falling_water ~ ~0.1 ~ 0.2 0.2 0.2 0 5 force
    playsound minecraft:block.bubble_column.whirlpool_ambient master @a ~ ~ ~ 0.5 1 0
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.Tick set compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.Tick",fallback:0},{type:"minecraft:constant",value:1}]}
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data{Tick:6} run function riol.assets:core/weapon/002.spear/skill/1/add_ultimate
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data{Tick:3} run particle minecraft:end_rod ~ ~0.05 ~ 0.1 0 0.1 0 1 force
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data{Tick:6} run particle minecraft:end_rod ~ ~0.05 ~ 0.1 0 0.1 0 1 force
    execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data{Tick:6} run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.Tick
    execute if score @s Skill1Duration matches ..0 run function riol.assets:core/weapon/002.spear/skill/1/remove