#> riol.assets:core/weapon/002.spear/skill/1/item/weapon/return
#
#   透明化解除(アイテム)
#
# @within riol.assets:core/weapon/002.spear/tick

execute if predicate riol.assets:weapon/002.spear/animation/idle/mainhand run item modify entity @s weapon.mainhand {type:"set_components",components:{item_model:"riol.cc:002.water_spear/weapon/idle"}}
execute if predicate riol.assets:weapon/002.spear/animation/weapon_skill/mainhand run item modify entity @s weapon.mainhand {type:"set_components",components:{item_model:"riol.cc:002.water_spear/weapon/weapon_skill"}}