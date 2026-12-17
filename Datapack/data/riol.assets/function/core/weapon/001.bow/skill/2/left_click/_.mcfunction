#> riol.assets:core/weapon/001.bow/skill/2/left_click/_
#
#
#
# @within
#   function riol.assets:trigger/left_click/_

### スキル1
    
    # 発動者を自分に設定
    tag @s add riol.cc.owner

    # CD
    tag @s add inCooldown.skill2
    scoreboard players set @s Skill2CD 100
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.CD set value 100
    execute if predicate riol.assets:weapon/001.bow/player/mainhand/gravity run item modify entity @s weapon.mainhand riol.assets:001.bow/is_cooldown

    # 召喚
    scoreboard players set $Distance Temporary 200
    execute anchored eyes positioned ^ ^ ^ run function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/_
    scoreboard players reset $Distance Temporary

    # 音
    playsound entity.warden.sonic_charge master @s ~ ~ ~ 2 2 1

    # すぐにてれぽーと
    function riol.assets:core/weapon/001.bow/skill/2/left_click/teleport

    tag @s remove riol.cc.trigger.left_click
    tag @s remove riol.cc.owner