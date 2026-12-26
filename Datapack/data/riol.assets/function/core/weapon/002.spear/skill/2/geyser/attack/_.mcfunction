#> riol.assets:core/weapon/002.spear/skill/2/geyser/attack/_
#
#
# @within
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/duration/_

    scoreboard players operation $Tmp2 Temporary = $Tmp Temporary
    execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.Attack int 1 run scoreboard players operation $Tmp2 Temporary /= $1000 Temporary
    scoreboard players operation $Tmp2 Temporary *= $1000 Temporary
    scoreboard players operation $Tmp Temporary -= $Tmp2 Temporary
    execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SummonEntityData.AttackDuration int 1 run scoreboard players get $Tmp Temporary
    scoreboard players reset $Tmp
    scoreboard players reset $Tmp2
    function riol.assets:core/weapon/002.spear/skill/2/geyser/attack/loop
    playsound minecraft:block.fire.extinguish master @a ~ ~ ~ 2 1
    function riol.assets:core/visual/view/spear/skill2/attack

    