-- Add here blocks | true for search, false for ignore
local whitelist = {
    ["minecraft:diamond_ore"] = true,
    ["minecraft:deepslate_diamond_ore"] = true,
    ["minecraft:ancient_debris"] = false,    
    ["createpropulsion:platinum_ore"] = false,
    ["createpropulsion:deepslate_platinum_ore"] = false,
}

local geo = peripheral.find("geo_scanner")

function LocateBlocks()
    local blocks = geo.scanBlocks(16)
    local cool_blocks = {}
    for _, block in ipairs(blocks) do
        if whitelist[block.name] then
            table.insert(cool_blocks, {["name"] = block.name, ["x"] = block.x, ["y"] = block.y + 1.62, ["z"] = block.z})
        end
    end
    return cool_blocks
end

function DrawBlocks(blocks)
    smartglasses.modules.overlay.clear()
    local owner = smartglasses.getOwner()

    local owner_data = {
        ["x"] = owner.x,
        ["y"] = owner.y,
        ["z"] = owner.z
    }

    for _, object in ipairs(blocks) do
        smartglasses.modules.overlay.createBlock({
            relativePosition = false,
            x = owner_data.x + object.x,
            y = owner_data.y + object.y,
            z = owner_data.z + object.z,
            block = object.name,
            depthTest = false
        })
    end
end

while true do
    local event, keyBind, keyPressDuration = os.pullEvent("glasses_key_pressed")
    if keyPressDuration <= 950 then
        DrawBlocks(LocateBlocks())
    elseif keyPressDuration > 1000 then
        smartglasses.modules.overlay.clear()
    end
    os.sleep(0.1)
end
