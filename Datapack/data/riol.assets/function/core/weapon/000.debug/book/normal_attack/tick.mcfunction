#> riol.assets:core/weapon/000.debug/book/normal_attack/tick
#
#
#
#

### デバッグ本の毎tick処理

    scoreboard players remove @s NormalAttackDuration 1
    execute if score @s NormalAttackDuration matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.Duration
    execute if score @s NormalAttackDuration matches ..0 run tag @s remove inSkill.normal_attack
    execute if score @s NormalAttackDuration matches ..0 run tag @s add inCooldown.normal_attack
    execute if score @s NormalAttackDuration matches ..0 run scoreboard players set @s NormalAttackCD 100
    execute if score @s NormalAttackDuration matches ..0 run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.NormalAttackData.CD set value 100
    execute if score @s NormalAttackDuration matches ..0 run playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 1 1 1
    execute if score @s NormalAttackDuration matches ..0 run playsound minecraft:block.fire.extinguish master @s ~ ~ ~ 0.5 1 1
    execute if score @s NormalAttackDuration matches ..0 run scoreboard players reset @s NormalAttackDuration