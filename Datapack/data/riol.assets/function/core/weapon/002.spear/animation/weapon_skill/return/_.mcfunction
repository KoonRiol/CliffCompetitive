#> riol.assets:core/weapon/002.spear/animation/weapon_skill/return/_
#
# アニメーションの戻し
#
# @within function riol.assets:core/weapon/002.spear/animation/weapon_skill/write/_

execute if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear run item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{item_model:"riol.cc:002.water_spear/weapon/idle",custom_model_data:{floats:[11]},attack_animation:{type:"whack"}}}
execute if predicate riol.assets:weapon/002.spear/player/cursor/water_spear run item modify entity @s player.cursor {type:"minecraft:set_components",components:{item_model:"riol.cc:002.water_spear/weapon/idle",custom_model_data:{floats:[11]},attack_animation:{type:"whack"}}}
execute unless predicate riol.assets:weapon/002.spear/player/mainhand/water_spear if predicate riol.assets:weapon/002.spear/player/hotbar/water_spear/all run function riol.assets:core/weapon/002.spear/animation/weapon_skill/return/hotbar
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData.Animation
scoreboard players reset $AnimationTmp Temporary