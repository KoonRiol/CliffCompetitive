#> riol.assets:core/ui/custom_effects/basic/damage_mitigation
#
#
#
# @within function riol.assets:core/ui/custom_effects/_

data modify storage riol_api: Tmp.custom_effects set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects
execute if data storage riol_api: Tmp.custom_effects[{id:"damageMitigation",name:"invincible"}] run function riol.assets:core/ui/custom_effects/special/invincible
data remove storage riol_api: Tmp.custom_effects[{id:"damageMitigation",name:"invincible"}]
execute unless data storage riol_api: Tmp.custom_effects[{id:"damageMitigation"}] run return run data remove storage riol_api: Tmp

### UIに表示

data modify storage riol_api: ui.custom_effects append value [{"text":"\u1017",font:"ui/custom_effects",shadow_color:0}]
data modify storage riol_api: ui.custom_effects_first append value [{"font":"default","translate":"space.-33"}]
data modify storage riol_api: ui.custom_effects_last append value [{"font":"default","translate":"space.-34"}]

data remove storage riol_api: Tmp