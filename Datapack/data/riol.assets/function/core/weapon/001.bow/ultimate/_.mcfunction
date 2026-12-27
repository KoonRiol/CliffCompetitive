#> riol.assets:core/weapon/001.bow/ultimate/_
#
#   必殺技を発動します
#
# @within riol.assets:trigger/offhand/_

### するでー

    # 必殺を使用
    tag @s add inSkill.ultimate
    scoreboard players set @s UltimateDuration 0
    execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Duration int 1 run scoreboard players get $WindBow.ultimate.ammo _Database
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point set value 0

    # 旋風を自分に付与
    data modify storage riol_api: CustomEffects.Argument.duration._ set value "infinity"
    data modify storage riol_api: CustomEffects.Argument.name set value "旋風よ、その矢を追え"
    data modify storage riol_api: CustomEffects.Argument.type set value "nore"
    data modify storage riol_api: CustomEffects.Argument.id set value "whirlWind"
    execute store result storage riol_api: CustomEffects.Argument.owner int 1 run scoreboard players get @s OhMyDatID
    data modify storage riol_api: CustomEffects.Argument.deathReset set value 1b
    data modify storage riol_api: CustomEffects.Argument.treatable set value 0b
    data modify storage riol_api: CustomEffects.Argument.stackable set value 0b
    function riol.cc:core/custom_effect/add
    data remove storage riol_api: CustomEffects


    # 音
    function riol.assets:core/visual/sound/bow/ultimate/use
    
    # 見た目
    function riol.assets:core/visual/view/bow/ultimate/use
