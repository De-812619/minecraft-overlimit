scoreboard players set @s ol.title 0
data modify storage overlimit:title rank set value "overlimit.title.rank.warning"
data modify storage overlimit:title color set value "gold"
data modify storage overlimit:title kill set value "overlimit.tk.warn"
data modify storage overlimit:title width set value "#500"
function overlimit:title/query_line with storage overlimit:title
data modify storage overlimit:title rank set value "overlimit.title.rank.danger"
data modify storage overlimit:title color set value "red"
data modify storage overlimit:title kill set value "overlimit.tk.dang"
data modify storage overlimit:title width set value "#200"
function overlimit:title/query_line with storage overlimit:title
data modify storage overlimit:title rank set value "overlimit.title.rank.crisis"
data modify storage overlimit:title color set value "dark_purple"
data modify storage overlimit:title kill set value "overlimit.tk.cris"
data modify storage overlimit:title width set value "#100"
function overlimit:title/query_line with storage overlimit:title
data modify storage overlimit:title rank set value "overlimit.title.rank.disaster"
data modify storage overlimit:title color set value "blue"
data modify storage overlimit:title kill set value "overlimit.tk.disa"
data modify storage overlimit:title width set value "#50"
function overlimit:title/query_line with storage overlimit:title
