#> riol.assets:core/weapon/001.bow/skill/2/right_click/duration
#
# Durationを処理します。
#
# @within function riol.assets:core/weapon/001.bow/tick

### スキル1のDuration処理

    scoreboard players remove @s Skill2Duration 1
    execute if score @s Skill2Duration matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.Duration
    execute if score @s Skill2Duration matches ..0 run tag @s remove inSkill.skill2
    execute if score @s Skill2Duration matches ..0 run function riol.assets:core/weapon/001.bow/skill/2/right_click/explode
    execute if score @s Skill2Duration matches ..0 run scoreboard players reset @s Skill2Duration