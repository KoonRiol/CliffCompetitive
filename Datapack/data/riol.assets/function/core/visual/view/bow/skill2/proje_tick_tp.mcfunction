#> riol.assets:core/visual/view/bow/skill2/proje_tick_tp
#
#
#
# @within function riol.assets:trigger/tick/_

# パーティクル
function riol.cc:core/owner_check/_ with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].ProjectileData
particle minecraft:dust_color_transition{scale:1,from_color:[1,0,1],to_color:[0,0,0]} ~ ~ ~ 0.1 0.1 0.1 0 1 force @a[tag=riol.cc.owner]
scoreboard players add @s SkillTick 1
execute if score @s SkillTick matches 20 run playsound minecraft:block.note_block.bit master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 1.2 0
execute if score @s SkillTick matches 40 run playsound minecraft:block.note_block.bit master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 1.2 0
execute if score @s SkillTick matches 60 run playsound minecraft:block.note_block.bit master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 1.2 0
execute if score @s SkillTick matches 80 run playsound minecraft:block.note_block.bit master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 1.2 0
execute if score @s SkillTick matches 100 run playsound minecraft:block.note_block.bit master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 1.2 0
execute if score @s SkillTick matches 120 run playsound minecraft:block.note_block.bit master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 1.2 0
execute if score @s SkillTick matches 140 run playsound minecraft:block.note_block.bit master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 1.2 0
execute if score @s SkillTick matches ..110 run particle minecraft:portal ^ ^ ^ 0 0 0 3 3 force
execute if score @s SkillTick matches 110 run particle minecraft:portal ^ ^ ^ 0 0 0 3 100 force
execute if score @s SkillTick matches 150 as @a[tag=riol.cc.owner] at @s run playsound entity.warden.sonic_charge master @s ~ ~ ~ 2 2 1
execute if score @s SkillTick matches 200.. run kill @s
tag @a[tag=riol.cc.owner] remove riol.cc.owner