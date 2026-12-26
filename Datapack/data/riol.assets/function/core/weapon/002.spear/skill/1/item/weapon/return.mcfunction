#> riol.assets:core/weapon/002.spear/skill/1/item/weapon/return
#
#   透明化解除(アイテム)
#
# @within riol.assets:core/weapon/002.spear/tick

item modify entity @s weapon.mainhand {type:"set_custom_data",tag:{riol_cc:{item:{invisible:false}}}}
execute if items entity @s weapon.mainhand *[item_model="riol.cc:002.water_spear/invisible/weapon/idle"] run item modify entity @s weapon.mainhand {type:"set_components",components:{item_model:"riol.cc:002.water_spear/weapon/idle"}}
execute if items entity @s weapon.mainhand *[item_model="riol.cc:002.water_spear/invisible/weapon/weapon_skill"] run item modify entity @s weapon.mainhand {type:"set_components",components:{item_model:"riol.cc:002.water_spear/weapon/weapon_skill"}}