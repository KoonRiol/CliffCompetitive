#> riol.assets:core/weapon/001.bow/skill/1/right_click/_
#
#
#
# @within
#   function riol.assets:trigger/left_click/_
#   function riol.assets:core/weapon/001.bow/tick
#   function riol.assets:core/weapon/001.bow/skill/1/left_click/duration

### スキル1

    # owner
    tag @s add riol.cc.owner

    # 爆発
    execute store result storage riol_api: Tmp.Owner int 1 run scoreboard players get @s OhMyDatID
    execute as @e[type=marker,tag=riol.cc.001_Bow.skill1.proje.set] at @s run function riol.assets:core/weapon/001.bow/skill/1/left_click/check with storage riol_api: Tmp
    data remove storage riol_api: Tmp
    tag @s remove riol.cc.owner

    # CD
    function #oh_my_dat:please
    tag @s add inCooldown.skill1
    scoreboard players set @s Skill1CD 30
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.CD set value 30
    item modify entity @s weapon.mainhand riol.assets:is_cooldown

    # Durationをリセット
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.Duration
    scoreboard players reset @s Skill1Duration
    tag @s remove inSkill.skill1

    tag @s remove riol.cc.trigger.left_click