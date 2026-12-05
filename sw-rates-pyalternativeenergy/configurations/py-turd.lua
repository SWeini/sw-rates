local logic = { type = "py-turd", stats = { priority = 100 } } ---@type Rates.Configuration.Type

local turd_beacon_name = "hidden-beacon-turd"
local turd_beacon = prototypes.entity[turd_beacon_name]
local turd_module_categories = turd_beacon.allowed_module_categories or {}
turd_module_categories["efficiency"] = nil
turd_module_categories["productivity"] = nil
turd_module_categories["speed"] = nil
turd_module_categories["quality"] = nil

logic.affects_entity = function(prototype)
    if (prototype.type ~= "assembling-machine") then
        return false
    end

    local effect_receiver = prototype.effect_receiver
    if (effect_receiver and not effect_receiver.uses_beacon_effects) then
        return false
    end

    local module_categories = prototype.allowed_module_categories or {}
    for category_name, _ in pairs(module_categories) do
        if (turd_module_categories[category_name]) then
            return true
        end
    end

    return false
end

logic.modify_from_entity = function(entity, conf, options)
    if (conf.type ~= "crafting-machine") then
        return
    end

    if (entity.type ~= "entity-ghost") then
        -- doesn't hurt to execute the code for non-ghosts, but it costs performance
        return
    end

    local beacons = conf.module_effects.beacons
    if (beacons) then
        for i = #beacons, 1, -1 do
            local beacon = beacons[i]
            if (beacon.beacon.name == turd_beacon_name) then
                table.remove(beacons, i)
            end
        end
    end

    local turd_module = remote.call('pywiki_turd_page', 'get_unlocked_module', entity.force.index, options.entity.name)
    if (turd_module) then
        if (not beacons) then
            beacons = {}
        end

        local module = prototypes.item[turd_module]
        if (not module) then
            local entity_name = options.entity.name
            local mk = entity_name:match("-mk0%d")
            if (mk) then
                module = prototypes.item[turd_module .. mk]
            end
        end

        if (module) then
            beacons[#beacons + 1] = {
                beacon = turd_beacon,
                quality = prototypes.quality.normal,
                count = 1,
                per_beacon_modules = { {
                    module = module,
                    quality = prototypes.quality.normal,
                    count = 1
                } }
            }
        end
    end

    if (beacons and #beacons == 0) then
        beacons = nil
    end

    conf.module_effects.beacons = beacons

    return conf
end

return logic
