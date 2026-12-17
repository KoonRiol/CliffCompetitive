#> riol.assets:core/ui/custom_effects/special/wind/whirlwind
#
#
#
# @within function riol.assets:core/ui/custom_effects/**

### UIに表示

data modify storage riol_api: ui.custom_effects append value [{"text":"\u1002",font:"ui/custom_effects_special",shadow_color:0}]
data modify storage riol_api: ui.custom_effects_first append value [{"font":"default","translate":"space.-11"}]
data modify storage riol_api: ui.custom_effects_last append value [{"font":"default","translate":"space.-12"}]