function riol.assets:core/weapon/001.bow/_database
function riol.assets:core/weapon/002.spear/_database

tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: System 死亡時の必殺技チャージ残量を設定しています..."}]
execute unless data storage riol_api: _Database.General.DeathUltimateLost.value run tellraw @a ["",{text:"[INFO]>>",color:"#608aff"},{text:" DATABASE: System 死亡時の必殺技チャージ残量が未設定です。初期値(30%)に設定しました。"}]
execute unless data storage riol_api: _Database.General.DeathUltimateLost.value run data modify storage riol_api: _Database.General.DeathUltimateLost.value set value 0.3f