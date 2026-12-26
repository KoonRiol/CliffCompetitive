#> riol.assets:core/ui/_
#
#
#
# @within function riol.cc:core/post/_

### UIに表示

execute if entity @s[tag=riol.cc.weapon.bow] run function riol.assets:core/ui/weapon/bow/_
execute if entity @s[tag=riol.cc.weapon.spear] run function riol.assets:core/ui/weapon/spear/_

execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].CustomEffects[0] run function riol.assets:core/ui/custom_effects/_

title @s actionbar [\
{storage:"riol_api:",nbt:"ui._",source:storage,interpret:true},\
{storage:"riol_api:",nbt:"ui.normal_attack",source:storage,interpret:true},\
{storage:"riol_api:",nbt:"ui.weapon_skill",source:storage,interpret:true},\
{storage:"riol_api:",nbt:"ui.ultimate",source:storage,interpret:true},\
{storage:"riol_api:",nbt:"ui.skill1",source:storage,interpret:true},\
{storage:"riol_api:",nbt:"ui.skill2",source:storage,interpret:true},\
{storage:"riol_api:",nbt:"ui._",source:storage,interpret:true},\
{storage:"riol_api:",nbt:"ui.custom_effects_first",source:storage,interpret:true},\
{storage:"riol_api:",nbt:"ui.custom_effects",source:storage,interpret:true},\
{storage:"riol_api:",nbt:"ui.custom_effects_last",source:storage,interpret:true}]

data remove storage riol_api: ui
