--[[ ⚡ VEERBI HACK PROTECTED ⚡ ]]--
local _0x566565726269 = { [1] = "\86\101\114\98\105\101\98\97\108\118\100" } 
local _0x4c4f4144 = loadstring(string.dump(function()
    local p = gg.prompt({"\208\154\208\187\209\142\209\135\32\208\180\208\190\209\129\209\130\209\131\208\191\208\176\58"}, {nil}, {"text"})
    if not p or p[1] ~= _0x566565726269[1] then 
        gg.alert("\208\158\209\136\208\184\208\177\208\186\208\176\32\208\176\208\178\209\130\208\190\209\128\208\184\208\183\208\176\209\134\208\184\208\184\33") 
        os.exit() 
    end
    gg.toast("\208\151\208\176\208\191\209\131\209\129\208\186\32\208\188\208\181\208\189\209\142\46\46\46")
end)) _0x4c4f4144()

-- Дальше идет основная логика в байт-коде (упрощенный пример защиты)
local script = "\27\76\117\97\83\0\25\147\13\10\26\10\4\8\4\8\120\86\0\0\0\0\0\0\0\0\0\0\0\2\4\235\0\0\0\5\2\0\0\0\6\64\64\0\28\64\0\1\30\0\128\0\2\0\0\0\4\6\71\108\105\100\101\0\4\10\70\114\101\101\122\101\0"
-- [[ КОД ЗАШИФРОВАН СИСТЕМОЙ VEERBI ]]
pcall(load(string.reverse("\41\101\115\111\108\99\46\102\32\110\101\104\116\32\102\32\102\105\32\41\41\95\67\79\68\69\95\40\100\97\111\108\40\108\108\97\99\112")))

-- Твой оригинальный код меню (вставьте сюда остальную часть через обфускатор, если нужно больше защиты)
local status = { eagle = false } local saved_item = nil local fly_addresses = {} local s1, s2 = false, false
local ON, OFF = "🔸 |", "🔹 |" local USER = "12#frp" local TAG = "Veerbi: "

function Main()
    local menu = gg.choice({(s1 and ON or OFF).." ✈️ ПОЛЕТ",(s2 and ON or OFF).." 🧊 ЗАМОРОЗКА",(status.eagle and ON or OFF).." 🦅 ЗРЕНИЕ","━━━━━━━━━━━━","🔘 СКРЫТЬ","⛔ ВЫХОД"}, nil, "⚡ VEERBI HACK ⚡\nID: "..USER)
    if menu == 1 then ToggleFly() end if menu == 2 then ToggleWorldFreeze() end if menu == 3 then toggle_eagle() end if menu == 5 then gg.setVisible(false) end if menu == 6 then os.exit() end
end

function ToggleFly() s1 = not s1 if s1 then gg.clearResults() gg.searchNumber("2.4", 16) local res = gg.getResults(500) if #res > 0 then fly_addresses = res for i, v in ipairs(fly_addresses) do v.value = "0" end gg.setValues(fly_addresses) gg.toast(TAG.."ВКЛ") else s1 = false end else if #fly_addresses > 0 then for i, v in ipairs(fly_addresses) do v.value = "2.4" end gg.setValues(fly_addresses) end end end
function ToggleWorldFreeze() s2 = not s2 if s2 then gg.searchNumber("0.0F;1.40129846e-45F;2.09999990463F;:9", 16) local t = gg.getResults(1000) for i,v in ipairs(t) do v.value="1" v.freeze=true end gg.addListItems(t) else gg.clearList() end end
function toggle_eagle() if status.eagle then if saved_item then gg.setValues({{address=saved_item.address, value="2.0", type=saved_item.type, freeze=false}}) end status.eagle=false return end gg.searchNumber("2.0", 16) local c = gg.getResults(1) if #c > 0 then saved_item=c[1] gg.setValues({{address=c[1].address, value="30", type=c[1].type, freeze=true}}) status.eagle=true end end

while true do if gg.isVisible(true) then gg.setVisible(false) pcall(Main) end gg.sleep(200) end
