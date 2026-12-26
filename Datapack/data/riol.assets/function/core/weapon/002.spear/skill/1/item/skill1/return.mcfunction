#> riol.assets:core/weapon/002.spear/skill/1/item/skill1/return
#
#   透明化解除(アイテム)
#
# @within riol.assets:core/weapon/002.spear/tick

item modify entity @s weapon.mainhand {type:"set_custom_data",tag:{riol_cc:{item:{invisible:false}}}}
item modify entity @s weapon.mainhand {type:"set_components",components:{item_model:"riol.cc:002.water_spear/skill1"}}