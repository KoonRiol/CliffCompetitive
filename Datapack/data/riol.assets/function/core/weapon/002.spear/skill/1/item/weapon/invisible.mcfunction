#> riol.assets:core/weapon/002.spear/skill/1/item/weapon/invisible
#
#   透明化(アイテム)
#
# @within riol.assets:core/weapon/002.spear/tick

item modify entity @s weapon.mainhand {type:"set_custom_data",tag:{riol_cc:{item:{invisible:true}}}}
execute if predicate riol.assets:weapon/002.spear/animation/idle/mainhand run item modify entity @s weapon.mainhand {type:"set_components",components:{item_model:"riol.cc:002.water_spear/invisible/weapon/idle"}}
execute if predicate riol.assets:weapon/002.spear/animation/weapon_skill/mainhand run item modify entity @s weapon.mainhand {type:"set_components",components:{item_model:"riol.cc:002.water_spear/invisible/weapon/weapon_skill"}}