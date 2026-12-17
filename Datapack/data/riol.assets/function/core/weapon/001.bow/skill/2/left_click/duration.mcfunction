#> riol.assets:core/weapon/001.bow/skill/2/right_click/duration
#
# Durationを処理します。
#
# @within 
#   function riol.assets:core/weapon/001.bow/tick
#   function riol.assets:core/weapon/001.bow/normal_attack/_

### スキル1のDuration処理

    scoreboard players remove @s Skill2Duration 1
    execute if score @s Skill2Duration matches ..0 run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.Duration
    execute if score @s Skill2Duration matches ..0 run tag @s add inCooldown.skill2
    execute if score @s Skill2Duration matches ..0 run scoreboard players set @s Skill2CD 200
    execute if score @s Skill2Duration matches ..0 run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill2Data.CD set value 200
    execute if score @s Skill2Duration matches ..0 run execute if predicate riol.assets:weapon/001.bow/player/mainhand/gravity run item modify entity @s weapon.mainhand riol.assets:001.bow/is_cooldown
    execute if score @s Skill2Duration matches ..0 run tag @s remove inSkill.skill2
    execute if score @s Skill2Duration matches ..0 run tag @s remove inSkill.skill2_left_click
    execute if score @s Skill2Duration matches ..0 run function riol.assets:core/weapon/001.bow/skill/2/left_click/teleport
    execute if score @s Skill2Duration matches ..0 run scoreboard players reset @s Skill2Duration