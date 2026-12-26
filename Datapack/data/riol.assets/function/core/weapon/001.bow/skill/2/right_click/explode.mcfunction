#> riol.assets:core/weapon/001.bow/skill/2/right_click/explode
#
# ブラックホールの吸い込みを処理
# @within 
#   function riol.assets:core/weapon/001.bow/skill/2/right_click/duration

    # 探索
    execute store result storage riol_api: Tmp.Owner int 1 run scoreboard players get @s OhMyDatID
    execute as @e[type=marker,tag=riol.cc.001_Bow.skill2.proje] run function riol.assets:core/weapon/001.bow/skill/2/right_click/check with storage riol_api: Tmp
    data remove storage riol_api: Tmp

    # 落下ダメージ対策
    tag @s add riol.cc.fallprotect
    attribute @s fall_damage_multiplier modifier add riol_api:explode_fall_damage -0.99 add_multiplied_total
    attribute @s safe_fall_distance modifier add riol_api:explode_fall_damage_block 3 add_value
    attribute @s gravity modifier add riol_api:explode_fall_gravity -0.1 add_multiplied_total

    # 引き寄せ
    tp @s ~ ~0.1 ~
    data modify storage pl_impulse: in.velocity set from storage riol_api: _Database.WindBow.skill2.impulse
    execute facing entity @e[type=marker,tag=riol.cc.explode,limit=1] feet run function pl_impulse:motion
    data remove storage pl_impulse: in.velocity
    kill @e[type=marker,tag=riol.cc.explode]

    # CD
    function #oh_my_dat:please
    tag @s add inCooldown.skill2
    scoreboard players set @s Skill2CD 60
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.CD set value 60
    execute if predicate riol.assets:weapon/001.bow/player/mainhand/gravity run item modify entity @s weapon.mainhand riol.assets:is_cooldown
