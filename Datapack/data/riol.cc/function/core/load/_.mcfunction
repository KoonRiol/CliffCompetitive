#> riol.cc:core/load/_
#
#
#
#

### Reload時の処理

# バージョンデータがあるかを見て初期Loadを行う。
execute unless data storage riol_api: {version:"v2.0.0 Release"} run function riol.cc:core/load/once/_

# データベース参照
function riol.assets:core/weapon/_database

# ゲームルールの変更
gamerule max_command_sequence_length 1000000
gamerule natural_health_regeneration false
forceload add 1 1 -1 -1

tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" すべてのデータベースの確認が終了しました。",color:"gold"}]


# メモ
# summon text_display ~ ~ ~ {billboard:"center",shadow:0b,see_through:1b,alignment:"center",Tags:["display"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[3f,3f,3f]},text:[{"font":"damage/whirlwind","text":"\u0B01"},{"font":"default","translate":"space.-1"},{"font":"default","translate":"space.-5/20"},{"text":"\u0B02\n2147483647"}],background:16711680}