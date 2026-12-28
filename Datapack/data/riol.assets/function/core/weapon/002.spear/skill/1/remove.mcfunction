#> riol.assets:core/weapon/002.spear/skill/1/remove
#
#
# @within
#   function riol.assets:trigger/right_click/_
#   function riol.assets:core/weapon/002.spear/skill/1/duration

### スキル1の強制解除
    
    data modify storage riol_api: AbsorptionAPI.Argument.Amount set value -5f
    execute if entity @s[tag=riol.cc.002_WaterSpear.skill1.jump_absorption] run function riol.cc:core/player/absorption/_
    data remove storage riol_api: AbsorptionAPI
    
    tag @s remove riol.cc.002_WaterSpear.skill2.jump
    tag @s remove riol.cc.002_WaterSpear.skill1.jump
    tag @s remove riol.cc.002_WaterSpear.skill1.jump_absorption


    effect clear @s minecraft:invisibility

    attribute @s minecraft:movement_speed modifier remove riol.assets:anywhere_swim
    attribute @s minecraft:step_height modifier remove riol.assets:anywhere_swim

    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{name:"潜水の防御力バフ"}]
    tag @s add inCooldown.skill1
    scoreboard players set @s Skill1CD 100
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.CD set value 100
    tag @s remove inSkill.skill1
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.Duration
    scoreboard players reset @s Skill1Duration
    
    playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.5 2 1
    playsound minecraft:entity.player.splash.high_speed master @a ~ ~ ~ 2 2 0