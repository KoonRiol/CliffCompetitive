#> riol.assets:core/weapon/002.spear/skill/2/geyser/tick
#
#
# @within
#   function riol.assets:trigger/tick/_

execute unless predicate riol.cc:stepping_on run return fail
# パーティクル
execute on passengers run function riol.assets:core/visual/view/spear/skill2/sphere/tick
execute if score @s SkillTick2 matches 0 run function riol.assets:core/weapon/002.spear/skill/2/geyser/start
execute if score @s SkillTick2 matches -2..20 store result score $Tmp Temporary run scoreboard players add @s SkillTick2 1
execute if score @s SkillTick2 matches 0..20 on passengers store result entity @s item.components."minecraft:custom_model_data".floats[0] int 1 run scoreboard players get $Tmp Temporary
execute if score @s SkillTick2 matches 20 run playsound minecraft:block.fire.extinguish master @a ~ ~ ~ 2 1
execute if score @s SkillTick2 matches 20 run function riol.assets:core/visual/view/spear/skill2/attack
execute if score @s SkillTick2 matches 21 run function riol.assets:core/weapon/002.spear/skill/2/geyser/duration/_