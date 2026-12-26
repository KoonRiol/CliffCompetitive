#> riol.assets:core/weapon/002.spear/skill/1/_
#
#
# @within
#   function riol.assets:trigger/right_click/_

### スキル1
    
    # 継続時間を設定
    function #oh_my_dat:please
    tag @s add inSkill.skill1
    scoreboard players set @s Skill1Duration 100
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Skill1Data.Duration set value 100

   # 潜水の防御バフを自分に付与
    data modify storage riol_api: CustomEffects.Argument.value set from storage riol_api: _Database.WaterSpear.skill1.buff_defense
    data modify storage riol_api: CustomEffects.Argument.duration._ set value "infinity"
    data modify storage riol_api: CustomEffects.Argument.name set value "潜水の防御力バフ"
    data modify storage riol_api: CustomEffects.Argument.type set value "mul"
    data modify storage riol_api: CustomEffects.Argument.id set value "defenseBoost"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
    data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    function riol.cc:core/custom_effect/add
    data remove storage riol_api: CustomEffects

    playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 2 2 1

    tag @s remove riol.cc.trigger.right_click