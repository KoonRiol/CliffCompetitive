#> riol.assets:core/weapon/002.spear/animation/item_swap/_
#
# アニメーションの反映(アイテム切り替え)
#
# @within function riol.assets:core/weapon/002.spear/tick

execute store result score $AnimationTmp Temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Item_Swap.Animation
execute if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear if score $AnimationTmp Temporary matches ..10 run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Item_Swap.Animation set compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"oh_my_dat:",path:"_[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Item_Swap.Animation",fallback:0},{type:"minecraft:constant",value:1}]}
execute if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear if score $AnimationTmp Temporary matches ..10 run function riol.assets:core/weapon/002.spear/animation/item_swap/write with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Item_Swap
execute unless predicate riol.assets:weapon/002.spear/player/mainhand/water_spear if score $AnimationTmp Temporary matches 1.. run function riol.assets:core/weapon/002.spear/animation/item_swap/return/_
execute unless predicate riol.assets:weapon/002.spear/player/mainhand/water_spear run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.Item_Swap.Animation set value 0i
scoreboard players reset $AnimationTmp Temporary