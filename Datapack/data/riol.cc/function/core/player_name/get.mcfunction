#
#
#
#
#

# Player名を取得
    
    summon armor_stand ~ ~100 ~ {Tags:["riol_api.get_player_name"],Marker:1b}
    loot replace entity @e[tag=riol_api.get_player_name,limit=1,sort=nearest,type=minecraft:armor_stand] weapon loot riol.cc:get_player_name
    data modify storage riol_api: Tmp.PlayerName set from entity @e[tag=riol_api.get_player_name,limit=1,sort=nearest,type=minecraft:armor_stand] equipment.mainhand.components."minecraft:profile".name
    kill @e[tag=riol_api.get_player_name,type=minecraft:armor_stand]

