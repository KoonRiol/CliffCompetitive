#> riol.assets:core/weapon/001.bow/weapon_skill/cd
#
# CDを処理します。
#
# @within function riol.assets:core/weapon/001.bow/tick

### 武器スキルの毎tickCD処理

    scoreboard players remove @s WeaponSkillCD 1
    execute if score @s WeaponSkillCD matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.CD
    execute if score @s WeaponSkillCD matches ..0 run tag @s remove inCooldown.weapon_skill
    execute if score @s WeaponSkillCD matches ..0 run playsound minecraft:block.iron_trapdoor.open master @s ~ ~ ~ 2 2 1
    execute if score @s WeaponSkillCD matches ..0 run playsound minecraft:block.iron_door.open master @s ~ ~ ~ 2 2 1
    execute if score @s WeaponSkillCD matches ..0 run playsound minecraft:block.iron_trapdoor.close master @s ~ ~ ~ 2 2 1
    execute if score @s WeaponSkillCD matches ..0 if predicate riol.assets:weapon/001.bow/player/mainhand/wind_bow run item modify entity @s weapon.mainhand riol.assets:001.bow/return/_
    execute if score @s WeaponSkillCD matches ..0 run scoreboard players reset @s WeaponSkillCD