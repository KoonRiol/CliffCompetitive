#> riol.assets:core/weapon/000.debug/book/normal_attack/cd
#
#
#
#

### デバッグ本の毎tickCD処理

    scoreboard players remove @s NormalAttackCD 1
    execute if score @s NormalAttackCD matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.CD
    execute if score @s NormalAttackCD matches ..0 run tag @s remove inCooldown.normal_attack
    execute if score @s NormalAttackCD matches ..0 run tag @s remove riol.cc.weapon.debug_book
    execute if score @s NormalAttackCD matches ..0 run tag @s remove riol.cc.trigger.tick
    execute if score @s NormalAttackCD matches ..0 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.5 1.5 1
    #execute if score @s NormalAttackCD matches ..0 run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.5 1 1
    execute if score @s NormalAttackCD matches ..0 run scoreboard players reset @s NormalAttackCD