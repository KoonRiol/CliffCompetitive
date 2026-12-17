#> riol.assets:core/weapon/001.bow/weapon_skill/press
#
#
#
# @within function riol.assets:trigger/right_click/_

### 右クリックを押し続けていることを検知

    execute unless entity @s[tag=inSkill.weapon_skill] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Duration set value 20
    execute unless entity @s[tag=inSkill.weapon_skill] run scoreboard players set @s WeaponSkillDuration 0
    execute unless entity @s[tag=inSkill.weapon_skill] if entity @s[tag=inSkill.ultimate] run scoreboard players set @s WeaponSkillDuration 20
    execute unless entity @s[tag=inSkill.weapon_skill] run scoreboard players set @s SkillTick 0
    execute unless entity @s[tag=inSkill.weapon_skill] run tag @s add inSkill.weapon_skill
    tag @s remove riol.cc.trigger.right_click
    tag @s add riol.cc.trigger.press_right_click