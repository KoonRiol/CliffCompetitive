#> riol.assets:core/ui/custom_effects/basic/received_damage
#
#
#
# @within function riol.assets:core/ui/custom_effects/_

### UIに表示

data modify storage riol_api: ui.custom_effects append value [{"text":"\u1018",font:"ui/custom_effects",shadow_color:0}]
data modify storage riol_api: ui.custom_effects_first append value [{"font":"default","translate":"space.-33"}]
data modify storage riol_api: ui.custom_effects_last append value [{"font":"default","translate":"space.-34"}]