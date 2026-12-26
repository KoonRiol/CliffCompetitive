#> riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/tick
#
#   武器スキルの長押し処理(必殺中)
#
# @within function riol.assets:core/weapon/001.bow/tick

### タグを削除等

    execute if entity @s[tag=!riol.cc.trigger.press_right_click] run return run function riol.assets:core/weapon/001.bow/weapon_skill/in_ultimate/shoot
    

    # 表示
    data modify storage riol_api: Tmp.SkillTick set value 20i
    data modify storage riol_api: Tmp.PlayerName set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].PlayerName
    execute unless items entity @s weapon.mainhand spyglass run function riol.assets:core/weapon/001.bow/animation/weapon_skill/write with storage riol_api: Tmp
    data remove storage riol_api: Tmp
    particle minecraft:dust_color_transition{scale:0.5,from_color:[0,1,0],to_color:[1,1,1]} ~ ~1 ~ 0.2 0.5 0.2 0 5 force
    tag @s remove riol.cc.trigger.press_right_click