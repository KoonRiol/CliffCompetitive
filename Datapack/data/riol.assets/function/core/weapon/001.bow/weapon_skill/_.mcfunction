#> riol.assets:core/weapon/001.bow/weapon_skill/_
#
#   武器スキルの長押し処理
#
# @within function riol.assets:core/weapon/001.bow/tick

### タグを削除等

    execute if entity @s[tag=!riol.cc.trigger.press_right_click] run return run function riol.assets:core/weapon/001.bow/weapon_skill/shoot/_
    

    # 表示/音とUIの初期化
    execute store result score $Tmp Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Duration
    execute if score @s WeaponSkillDuration = $Tmp Temporary run function riol.assets:core/visual/view/bow/weapon_skill/duration_init
    scoreboard players reset $Tmp Temporary
    
    scoreboard players add @s WeaponSkillDuration 1
    scoreboard players add @s SkillTick 1
    tag @s remove riol.cc.trigger.press_right_click