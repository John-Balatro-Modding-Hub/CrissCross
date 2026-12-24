CrissCross.KEYS.Debug = {
    HundredShops = false,
    AllShopsAllowed = false,
    prints = false
}
if CrissCross.KEYS.Debug.HundredShops then
    for i = 1, 100 do
        CrissCross.KEYS.Shop{
            key = "aaaa"..i,
            order = 100+i,
            autogen_gateway = {pos = {x = 3, y = 2}},
            update = function(self, dt)
                print("aaaaaaaaaaaaaaaaa")
            end
        }
    end
end