#> riol.assets:core/weapon/001.bow/skill/1/left_click/duration
#
# Durationを処理します。
#
# @within function riol.assets:core/weapon/001.bow/tick

### スキル1のDuration処理

    scoreboard players remove @s Skill1Duration 1
    execute if score @s Skill1Duration matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.Duration
    execute if score @s Skill1Duration matches ..0 run tag @s remove inSkill.skill1
    execute if score @s Skill1Duration matches ..0 run function riol.assets:core/weapon/001.bow/skill/1/left_click/use
    execute if score @s Skill1Duration matches ..0 run scoreboard players reset @s Skill1Duration