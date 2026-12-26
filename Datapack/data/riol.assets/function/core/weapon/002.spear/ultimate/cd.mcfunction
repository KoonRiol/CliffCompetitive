#> riol.assets:core/weapon/002.spear/ultimate/cd
#
# CDを処理します。
#
# @within function riol.assets:core/weapon/002.spear/tick

### 必殺技の毎tickCD処理

    function #oh_my_dat:please
    scoreboard players remove @s UltimateCD 1
    execute if score @s UltimateCD matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.CD
    execute if score @s UltimateCD matches ..0 run tag @s remove inCooldown.ultimate
    #execute if score @s UltimateCD matches ..0 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.5 1.5 1
    #execute if score @s UltimateCD matches ..0 run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.5 1 1
    execute if score @s UltimateCD matches ..0 run scoreboard players reset @s UltimateCD