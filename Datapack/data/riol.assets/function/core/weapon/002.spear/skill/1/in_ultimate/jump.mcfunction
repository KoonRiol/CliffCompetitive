#> riol.assets:core/weapon/002.spear/skill/1/in_ultimate/jump
#
#
# @within
#   function riol.assets:trigger/jump/_
#   function riol.assets:core/weapon/002.spear/skill/2/geyser/jump


### 実行

    tag @s add riol.cc.002_WaterSpear.skill1.jump
    tag @s add riol.cc.002_WaterSpear.skill1.jump_
    tag @s add riol.cc.002_WaterSpear.skill1.jump_absorption
    data modify storage riol_api: AbsorptionAPI.Argument.Amount set value 5f
    function riol.cc:core/player/absorption/_
    data remove storage riol_api: AbsorptionAPI

    execute if entity @s[tag=!riol.cc.002_WaterSpear.skill2.jump] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation"}].value set compute default integer {type:"minecraft:max",inputs:[{type:"minecraft:constant",value:0},{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},right:{type:"minecraft:constant",value:1}}]}
    data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:"fluctuation",value:0i}]
    playsound minecraft:block.bubble_column.whirlpool_inside master @a ~ ~ ~ 2 2 0
    execute positioned ~ ~1 ~ run function riol.assets:core/visual/view/spear/skill1/attack