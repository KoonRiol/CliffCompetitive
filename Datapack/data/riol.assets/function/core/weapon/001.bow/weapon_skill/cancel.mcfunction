#> riol.assets:core/weapon/001.bow/weapon_skill/cancel
#
#   武器スキルのキャンセル処理
#
# @within riol.assets:core/weapon/001.bow/tick

### 
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Duration
    scoreboard players reset @s SkillTick
    scoreboard players reset @s WeaponSkillDuration
    tag @s remove inSkill.weapon_skill
    tag @s remove riol.cc.trigger.press_right_click