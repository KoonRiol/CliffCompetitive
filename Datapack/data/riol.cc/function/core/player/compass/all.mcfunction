#> riol.cc:core/player/compass/all
#
#
#
# @within function riol.cc:core/player/compass/_

$execute if predicate riol.cc:item/mainhand/compass run item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{lodestone_tracker:{target:{pos:[$(PosX)d,$(PosY)d,$(PosZ)d],dimension:"minecraft:overworld"}}}}
$execute if predicate riol.cc:item/offhand/compass run item modify entity @s weapon.offhand {type:"minecraft:set_components",components:{lodestone_tracker:{target:{pos:[$(PosX)d,$(PosY)d,$(PosZ)d],dimension:"minecraft:overworld"}}}}
$execute if predicate riol.cc:item/cursor/compass run item modify entity @s player.cursor {type:"minecraft:set_components",components:{lodestone_tracker:{target:{pos:[$(PosX)d,$(PosY)d,$(PosZ)d],dimension:"minecraft:overworld"}}}}
execute unless predicate riol.cc:item/mainhand/compass unless predicate riol.cc:item/offhand/compass if predicate riol.cc:item/hotbar/compass/all run function riol.cc:core/player/compass/hotbar with storage riol_api: PlayerCompass