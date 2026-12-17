#> riol.assets:core/weapon/002.spear/skill/2/add_attackspeed
#
#
#
# @within 
#   function riol.assets:core/weapon/002.spear/skill/passive/fluctuation/update
#   function riol.assets:core/weapon/002.spear/skill/passive/fluctuation/add
scoreboard players operation @s[tag=riol.cc.check_entity] AttackSpeed += $WaterSpear.skill2.addSpeed _Database
tag @s[tag=riol.cc.check_entity] remove riol.cc.check_entity