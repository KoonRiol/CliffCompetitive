#> riol.assets:core/weapon/001.bow/ultimate/spyglass/_
#
#   望遠鏡モードとの切り替えをします。
#
# @within riol.assets:trigger/offhand/_

execute if predicate riol.assets:item/emerald/offhand run item modify entity @s weapon.offhand {type:set_components,components:{item_model:"minecraft:spyglass"}}
execute if predicate riol.assets:item/emerald/offhand run return run item modify entity @s weapon.offhand riol.assets:001.bow/to_spyglass
execute if predicate riol.assets:item/spyglass/offhand run item modify entity @s weapon.offhand riol.assets:001.bow/return/_
execute if predicate riol.assets:item/spyglass/offhand run item modify entity @s weapon.offhand {type:"minecraft:set_components",components:{item_model:"riol.cc:001.wind_bow/weapon/idle",custom_model_data:{floats:[20]},attack_animation:{type:"whack"}}}
execute if predicate riol.assets:item/spyglass/offhand run return run item modify entity @s weapon.offhand riol.assets:001.bow/to_emerald