#> riol.assets:core/weapon/001.bow/skill/1/cd
#
# CDを処理します。
#
# @within function riol.assets:core/weapon/001.bow/tick

### スキル1の毎tickCD処理

    scoreboard players remove @s Skill1CD 1
    execute if score @s Skill1CD matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.CD
    execute if score @s Skill1CD matches ..0 run tag @s remove inCooldown.skill1
    execute if score @s Skill1CD matches ..0 run playsound minecraft:block.iron_trapdoor.open master @s ~ ~ ~ 2 2 1
    execute if score @s Skill1CD matches ..0 run playsound minecraft:block.iron_door.open master @s ~ ~ ~ 2 2 1
    execute if score @s Skill1CD matches ..0 run playsound minecraft:block.iron_trapdoor.close master @s ~ ~ ~ 2 2 1
    execute if score @s Skill1CD matches ..0 if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bomb run item modify entity @s weapon.mainhand riol.assets:001.bow/return/_
    execute if score @s Skill1CD matches ..0 run scoreboard players reset @s Skill1CD