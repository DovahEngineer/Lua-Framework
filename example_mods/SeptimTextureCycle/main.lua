local textureDirectory = "Textures"

local texturePaths = {
    textureDirectory .. "\\coin01_red.dds",
    textureDirectory .. "\\coin01_green.dds",
    textureDirectory .. "\\coin01_blue.dds",
    textureDirectory .. "\\coin01_white.dds",
    textureDirectory .. "\\coin01_black.dds",
    textureDirectory .. "\\coin01_pink.dds",
    textureDirectory .. "\\coin01_orange.dds"
}

RegisterForEvent("SaveLoaded", function()
    print("SeptimTextureCycle", "Save Loaded")
    print("SeptimTextureCycle",
        "Starting animation with " .. #texturePaths .. " textures")

    Septim.SetSeptimTextures(texturePaths)
end)

RegisterForEvent("NewGame", function()
    Septim.SetSeptimTextures(texturePaths)
end)

RegisterForEvent("DataLoaded", function()
    print("SeptimTextureCycle", "Data Loaded")
end)