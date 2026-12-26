#> riol.assets:core/weapon/001.bow/skill/2/left_click/loop/check
#
#
#
# @within 
#   function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/_
tag @s remove riol.cc.return
execute align xyz positioned ~0.5 ~ ~0.5 unless block ~ ~-1 ~ #better_collision:on_check run summon marker ^ ^ ^ {Tags:["riol.cc.projectile","riol.cc.001_Bow.skill2.proje.set","riol.cc.trigger.tick","riol.cc.init"]}
execute align xyz positioned ~0.5 ~ ~0.5 if block ~ ~-1 ~ #better_collision:on_check positioned ~ ~0.5 ~ run summon marker ^ ^ ^ {Tags:["riol.cc.projectile","riol.cc.001_Bow.skill2.proje.set","riol.cc.trigger.tick","riol.cc.init"]}
execute as @e[type=marker,tag=riol.cc.init,limit=1] run function #oh_my_dat:please
execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].ProjectileData.Owner int 1 run scoreboard players get @s OhMyDatID
execute unless predicate riol.cc:is_sneaking run particle minecraft:portal ^ ^ ^ 0 0 0 3 100 force
tag @e[type=marker,tag=riol.cc.init,limit=1] remove riol.cc.init