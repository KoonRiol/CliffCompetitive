#> riol.assets:core/visual/view/bow/skill1/proje_tick
#
#
#
# @within function riol.assets:trigger/tick/_

# 回転とパーティクル
function riol.cc:core/owner_check/_ with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].ProjectileData
execute rotated ~15 0 run tp @s ~ ~ ~ ~ 0
particle minecraft:dust_color_transition{scale:1,from_color:[0,1,0],to_color:[1,1,1]} ^ ^ ^1 0 0 0 0 1 force @a[tag=riol.cc.owner]
particle minecraft:dust_color_transition{scale:1,from_color:[0,1,0],to_color:[1,1,1]} ^ ^ ^-1 0 0 0 0 1 force @a[tag=riol.cc.owner]
particle minecraft:dust_color_transition{scale:2,from_color:[0,1,0],to_color:[1,1,1]} ~ ~0.2 ~ 0 0.05 0 0 3 force @a[tag=riol.cc.owner]
scoreboard players add @s SkillTick 1
execute if score @s SkillTick matches 20 run playsound minecraft:block.note_block.banjo master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 0.5 0
execute if score @s SkillTick matches 40 run playsound minecraft:block.note_block.banjo master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 0.5 0
execute if score @s SkillTick matches 60 run playsound minecraft:block.note_block.banjo master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 0.5 0
execute if score @s SkillTick matches 80 run playsound minecraft:block.note_block.banjo master @a[tag=riol.cc.owner] ~ ~ ~ 2.1 0.5 0
tag @a[tag=riol.cc.owner] remove riol.cc.owner