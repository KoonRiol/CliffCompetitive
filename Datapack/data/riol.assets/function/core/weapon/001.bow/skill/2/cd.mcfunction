#> riol.assets:core/weapon/001.bow/skill/2/cd
#
# CDを処理します。
#
# @within function riol.assets:core/weapon/001.bow/tick

### スキル2の毎tickCD処理

    scoreboard players remove @s Skill2CD 1
    execute if score @s Skill2CD matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.CD
    execute if score @s Skill2CD matches ..0 run tag @s remove inCooldown.skill2
    execute if score @s Skill2CD matches ..0 run playsound minecraft:block.iron_trapdoor.open master @s ~ ~ ~ 2 2 1
    execute if score @s Skill2CD matches ..0 run playsound minecraft:block.iron_door.open master @s ~ ~ ~ 2 2 1
    execute if score @s Skill2CD matches ..0 run playsound minecraft:block.iron_trapdoor.close master @s ~ ~ ~ 2 2 1
    execute if score @s Skill2CD matches ..0 if predicate riol.assets:weapon/001.bow/player/mainhand/gravity run item modify entity @s weapon.mainhand riol.assets:001.bow/return/_
    execute if score @s Skill2CD matches ..0 run scoreboard players reset @s Skill2CD