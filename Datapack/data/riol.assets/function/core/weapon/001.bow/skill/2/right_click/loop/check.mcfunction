#> riol.assets:core/weapon/001.bow/skill/2/right_click/loop/check
#
#
#
# @within 
#   function riol.assets:core/weapon/001.bow/skill/2/right_click/loop/_
tag @s remove riol.cc.return
summon marker ^ ^ ^ {Tags:["riol.cc.projectile","riol.cc.001_Bow.skill2.proje","riol.cc.trigger.tick","riol.cc.init"]}
execute as @e[type=marker,tag=riol.cc.init,limit=1] run function #oh_my_dat:please
execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].ProjectileData.Owner int 1 run scoreboard players get @s OhMyDatID
tag @e[type=marker,tag=riol.cc.init,limit=1] remove riol.cc.init

particle minecraft:portal ^ ^ ^ 0 0 0 3 100 force @s