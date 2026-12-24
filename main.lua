CrissCross = SMODS.current_mod

CrissCross.optional_features = {
    object_weights = true
}

-- Based on PPU loading code
local nativefs = SMODS.NFS

local function load_file_native(path)
    if not path or path == "" then
        error("No path was provided to load.")
    end
    local file_path = path
    local file_content, err = nativefs.read(file_path)
    if not file_content then
        return nil,
        "Error reading file '" .. path .. "' for mod with ID '" .. SMODS.current_mod.id .. "': " .. err
    end
    local path_len = string.len(SMODS.current_mod.path) + 1
    local short_path = string.sub(path, path_len, path:len())
    assert(SMODS.load_file(short_path))()
end

function CrissCross.load_files(path, blacklist)
    blacklist = blacklist or {}
    local info = nativefs.getDirectoryItemsInfo(path)
    table.sort(info, function(a, b)
        return a.name < b.name
    end)
    for _, v in ipairs(info) do
        if v.type == "directory" and not blacklist[v.name] then
            CrissCross.load_files(path .. '/' .. v.name, blacklist)
        elseif string.find(v.name, "%.lua$") and not blacklist[v.name] then -- no X.lua.txt files or whatever unless they are also lua files
            load_file_native(path .. "/" .. v.name)
        end
    end
end

CrissCross.load_files(CrissCross.path .. 'lib')
CrissCross.load_files(CrissCross.path .. 'content/phase1')
CrissCross.load_files(CrissCross.path .. 'content/phase2')
SMODS.handle_loc_file(CrissCross.path)
