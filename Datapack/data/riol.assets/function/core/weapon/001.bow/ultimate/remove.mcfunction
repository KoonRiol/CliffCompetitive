#> riol.assets:core/weapon/001.bow/ultimate/remove
#
#   必殺技を解除します。
#
# @within riol.assets:core/weapon/001.bow/ultimate/subtract

    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"whirlWind"}]
    playsound minecraft:block.bell.use master @s ~ ~ ~ 1 1
    playsound minecraft:block.beacon.deactivate master @a ~ ~ ~ 1 1
    data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Point set value 0
    tag @s remove inSkill.ultimate
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.UltimateData.Duration
    scoreboard players reset @s UltimateDuration