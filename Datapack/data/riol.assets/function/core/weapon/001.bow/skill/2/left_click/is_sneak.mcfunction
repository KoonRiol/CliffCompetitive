#> riol.assets:core/weapon/001.bow/skill/2/left_click/is_sneak
#
#
#
# @within
#   function riol.assets:trigger/left_click/_

### スキル1
    
    # 発動者を自分に設定
    tag @s add riol.cc.owner

    # 召喚
    scoreboard players set $Distance Temporary 200
    execute anchored eyes positioned ^ ^ ^ run function riol.assets:core/weapon/001.bow/skill/2/left_click/loop/_
    scoreboard players reset $Distance Temporary

    #音
    playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1 1 1

    # 制限時間設定
    function #oh_my_dat:please
    tag @s add inSkill.skill2
    tag @s add inSkill.skill2_left_click
    scoreboard players set @s Skill2Duration 160
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.Duration set value 160

    tag @s remove riol.cc.trigger.left_click
    tag @s remove riol.cc.owner