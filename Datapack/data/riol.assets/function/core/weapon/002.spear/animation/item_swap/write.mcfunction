#> riol.assets:core/weapon/002.spear/animation/item_swap/write
#
# アニメーションの反映(アイテム切り替え)
#
# @within function riol.assets:core/weapon/002.spear/animation/item_swap/_

$item modify entity @s weapon.mainhand {type:"set_components",components:{custom_model_data:{floats:[$(Animation)]}}}