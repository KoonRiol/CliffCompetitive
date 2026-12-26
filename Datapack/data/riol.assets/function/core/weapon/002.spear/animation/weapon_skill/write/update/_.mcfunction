#> riol.assets:core/weapon/002.spear/animation/weapon_skill/write/update/_
#
# アニメーションの戻し
#
# @within function riol.assets:core/weapon/002.spear/animation/weapon_skill/write/_

$execute if predicate riol.assets:weapon/002.spear/player/mainhand/water_spear run item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{item_model:"riol.cc:002.water_spear/weapon/weapon_skill",custom_model_data:{floats:[$(Animation)]},attack_animation:{type:"none"}}}
$execute if predicate riol.assets:weapon/002.spear/player/cursor/water_spear run item modify entity @s player.cursor {type:"minecraft:set_components",components:{item_model:"riol.cc:002.water_spear/weapon/weapon_skill",custom_model_data:{floats:[$(Animation)]},attack_animation:{type:"none"}}}
execute unless predicate riol.assets:weapon/002.spear/player/mainhand/water_spear if items entity @s hotbar.* *[minecraft:custom_data~{riol_cc:{item:{id:"002.Water_spear"}}}] run function riol.assets:core/weapon/002.spear/animation/weapon_skill/write/update/hotbar with storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].WeaponData.WeaponSkillData