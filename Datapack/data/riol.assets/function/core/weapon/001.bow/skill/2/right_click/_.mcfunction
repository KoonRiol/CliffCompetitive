#> riol.assets:core/weapon/001.bow/skill/2/right_click/_
#
#
#
# @within
#   function riol.assets:trigger/right_click/_

### スキル1
    
    # 発動者を自分に設定
    tag @s add riol.cc.owner

    # 召喚
    scoreboard players set $Distance Temporary 80
    execute anchored eyes positioned ^ ^ ^ run function riol.assets:core/weapon/001.bow/skill/2/right_click/loop/_
    scoreboard players reset $Distance Temporary

    #音
    playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 0.5 1 1

    # 制限時間設定
    function #oh_my_dat:please
    tag @s add inSkill.skill2
    scoreboard players set @s Skill2Duration 40
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.Duration set value 40

    tag @s remove riol.cc.trigger.right_click
    tag @s remove riol.cc.owner