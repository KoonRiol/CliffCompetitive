#> riol.assets:core/ui/custom_effects/special/spear/fluctuation/_
#
#
#
# @within function riol.assets:core/ui/custom_effects/**

### UIに表示

data modify storage riol_api: ui.Tmp set value [{text:"\u1003",font:"ui/custom_effects_special",shadow_color:0},{"font":"default","translate":"space.-11"},{text:"00",font:"ui/custom_effects_unifont",shadow_color:0},{"font":"default","translate":"space.3"}]
execute store result storage riol_api: ui.Tmp[2].text int 1 run scoreboard players get $Value Temporary
data modify storage riol_api: ui.Tmp[2].text set compute default integer {type:"minecraft:add",inputs:[{type:"min",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[{id:\"fluctuation\"}].value"},{type:"minecraft:constant",value:99}]},{type:"minecraft:constant",value:100}]}
data modify storage riol_api: ui.Tmp[2].text set string storage riol_api: ui.Tmp[2].text 1
data modify storage riol_api: ui.custom_effects append from storage riol_api: ui.Tmp
data modify storage riol_api: ui.custom_effects_first append value [{"font":"default","translate":"space.-24"}]
data modify storage riol_api: ui.custom_effects_last append value [{"font":"default","translate":"space.-24"}]