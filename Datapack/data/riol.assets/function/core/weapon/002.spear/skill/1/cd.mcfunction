#> riol.assets:core/weapon/002.spear/skill/1/cd
#
# CDを処理します。
#
# @within function riol.assets:core/weapon/002.spear/tick

### スキル1の毎tickCD処理

    scoreboard players remove @s Skill1CD 1
    execute if score @s Skill1CD matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.CD
    execute if score @s Skill1CD matches ..0 run tag @s remove inCooldown.skill1
    execute if score @s Skill1CD matches ..0 run playsound minecraft:block.iron_trapdoor.open master @s ~ ~ ~ 2 2 1
    execute if score @s Skill1CD matches ..0 run playsound minecraft:block.iron_door.open master @s ~ ~ ~ 2 2 1
    execute if score @s Skill1CD matches ..0 run playsound minecraft:block.iron_trapdoor.close master @s ~ ~ ~ 2 2 1
    execute if score @s Skill1CD matches ..0 run scoreboard players reset @s Skill1CD