#> riol.assets:core/weapon/001.bow/skill/2/left_click/teleport
#
# ブラックホールの吸い込みを処理
# @within 
#   function riol.assets:core/weapon/001.bow/skill/2/left_click/duration
#   function riol.assets:core/weapon/001.bow/skill/2/left_click/_

    # 探索
    execute store result storage riol_api: Tmp.Owner int 1 run scoreboard players get @s OhMyDatID
    execute as @e[type=marker,tag=riol.cc.001_Bow.skill2.proje.set] run function riol.assets:core/weapon/001.bow/skill/2/left_click/check with storage riol_api: Tmp
    data remove storage riol_api: Tmp

    # 落下ダメージ対策
    tag @s add riol.cc.fallprotect
    attribute @s fall_damage_multiplier modifier add riol_api:explode_fall_damage -0.99 add_multiplied_total
    attribute @s safe_fall_distance modifier add riol_api:explode_fall_damage_block 3 add_value
    attribute @s gravity modifier add riol_api:explode_fall_gravity -0.1 add_multiplied_total

    # 引き寄せ
    summon marker ~ ~ ~ {Tags:["riol.cc.player_point"]}
    execute positioned as @e[type=marker,tag=riol.cc.teleport_point,limit=1] run tp @s ~ ~ ~
    execute as @e[type=marker,tag=riol.cc.player_point] at @s facing entity @e[type=marker,tag=riol.cc.teleport_point,limit=1] feet run function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/tp
    scoreboard players reset $riol.cc.return_block Temporary
    kill @e[type=marker,tag=riol.cc.teleport_point]
    kill @e[type=marker,tag=riol.cc.player_point]
    playsound minecraft:entity.player.teleport master @a ~ ~ ~ 2 1 0
    playsound minecraft:entity.player.teleport master @a ~ ~ ~ 2 1 0
    playsound minecraft:entity.player.teleport master @a ~ ~ ~ 2 1 0
