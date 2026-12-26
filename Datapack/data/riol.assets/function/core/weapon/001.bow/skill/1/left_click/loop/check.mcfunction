#> riol.assets:core/weapon/001.bow/skill/1/left_click/loop/check
#
#
#
# @within 
#   function riol.assets:core/weapon/001.bow/skill/1/left_click/loop/_
tag @s remove riol.cc.return
summon marker ^ ^ ^ {Tags:["riol.cc.projectile","riol.cc.001_Bow.skill1.proje.set","riol.cc.trigger.tick","riol.cc.init"]}
execute as @e[type=marker,tag=riol.cc.init,limit=1] run function #oh_my_dat:please
execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].ProjectileData.Owner int 1 run scoreboard players get @s OhMyDatID
tag @e[type=marker,tag=riol.cc.init,limit=1] remove riol.cc.init