---A single entity or concept consuming and producing some nodes.
---@class Rates.Configuration.Base
---@field type string
---@field id? string
---@field entity? LuaEntityPrototype
---@field quality? LuaQualityPrototype
---@field module_effects? Rates.Configuration.ModuleEffects
---@field annotations? Rates.Configuration.Annotation[]

---Description for a type of configuration.
---@class (exact) Rates.Configuration.Type
---@field type string must be unique, please use a mod-specific prefix like "my-mod-"
---@field stats? Rates.Configuration.Type.Stats
---
---Generates the id field (the fields in Rates.Configuration.Base are added on top)
---@field get_id? fun(conf: Rates.Configuration): string
---Used to provide GUI in the recipe column
---@field gui_recipe? fun(conf: Rates.Configuration): Rates.Gui.NodeDescription
---Used to provide GUI in the entity column
---@field gui_entity? fun(conf: Rates.Configuration): Rates.Gui.NodeDescription
---Used to provide GUI in the fuel column
---@field gui_fuel? fun(conf: Rates.Configuration): Rates.Gui.NodeDescription
---Used to group similar configurations
---@field gui_grouping? fun(conf: Rates.Configuration): Rates.Gui.GroupingDescription
---Calculates the production rates of a configuration
---@field get_production? fun(conf: Rates.Configuration, result: Rates.Configuration.Amount[], options: Rates.Configuration.ProductionOptions)
---Get annotations about configuration
---@field get_annotations? fun(conf: Rates.Configuration): Rates.Configuration.Annotation[]?
---Used to provide GUI of annotations
---@field gui_annotation? fun(annotation: Rates.Configuration.Annotation, conf: Rates.Configuration) : Rates.Gui.AnnotationDescription?
---
---Used to divide fluids and heat into different temperatures
---@field fill_generated_temperatures? fun(result: Rates.GeneratedTemperatures)
---Used to provide scripted locations (need to provide the transport methods yourself)
---@field fill_progression_locations? fun(result: string[], options: Rates.Progression.Options)
---Used to provide scripted elements that are relevant for milestone calculations
---@field fill_progression? fun(result: Rates.Progression.Rules, options: Rates.Progression.Options)
---Used to provide Factoriopedia-like information
---@field fill_basic_configurations? fun(result: Rates.Configurations, options: Rates.Configuration.FillBasicOptions)
---Used for performance optimizations (for get_from_entity, modify_from_entity and analyze_flow)
---@field affects_entity? fun(prototype: LuaEntityPrototype): boolean
---Used to give the best possible description of an existing entity
---@field get_from_entity? fun(entity: LuaEntity, options: Rates.Configuration.FromEntityOptions.Internal): Rates.Configuration?
---Used to modify the result of get_from_entity
---@field modify_from_entity? fun(entity: LuaEntity, conf: Rates.Configuration, options: Rates.Configuration.FromEntityOptions.Internal): Rates.Configuration?
---Used to analyze fluid and item flow
---@field analyze_flow? fun(entity: LuaEntity, prototype: LuaEntityPrototype, inputs: Rates.Analyzer.EntityInputs): Rates.Analyzer.EntityOutputs?

---@class (exact) Rates.Configuration.Type.Stats
---@field priority? number defaults to 0

---@class (exact) Rates.GeneratedTemperatures
---@field fluids table<string, table<number, true>>
---@field heat table<number, true>

---@class (exact) Rates.Progression.Options
---@field locations string[]
---@field blocked_types? string[]

---@alias Rates.Progression.Rules table<string, Rates.Progression.Rule>

---@class (exact) Rates.Progression.Rule
---@field pre Rates.Progression.Pre
---@field post Rates.Progression.Post
---@field multi? string[] will generate multiple rules by replacing a trailing * with each of these strings

---@class Rates.Progression.SingleItem : string

---@alias Rates.Progression.Pre (Rates.Progression.SingleItem | Rates.Progression.MultiItemPre)[]
---@alias Rates.Progression.Post (Rates.Progression.SingleItem | Rates.Progression.MultiItemPost)[]
---@alias Rates.Progression.MultiItemPre Rates.Progression.SingleItem[] any of the items fulfills the precondition
---@alias Rates.Progression.MultiItemPost Rates.Progression.SingleItem[] this will mark all postconditions as fulfilled

---@class (exact) Rates.Configuration.FillBasicOptions

---@class (exact) Rates.Configuration.FromEntityOptions
---@field use_ghosts? boolean defaults to true (use ghosts and everything else that will be built eventually)
---@field analyzer_inputs? Rates.Analyzer.EntityInputs
---@field beacon_context? Rates.BeaconContext

---@class (exact) Rates.Configuration.FromEntityOptions.Internal
---@field use_ghosts boolean
---@field analyzer_inputs? Rates.Analyzer.EntityInputs
---@field beacon_context? Rates.BeaconContext
---@field type string type of the entity
---@field entity LuaEntityPrototype prototype of the entity
---@field quality LuaQualityPrototype quality of the entity

---@class (exact) Rates.BeaconContext.SingleBeacon
---@field entity LuaEntity
---@field supply_area BoundingBox
---@field beacon LuaEntityPrototype
---@field quality LuaQualityPrototype
---@field per_beacon_modules? Rates.Configuration.Module[]

---@class Rates.BeaconContext.ChunkId : number

---@class (exact) Rates.BeaconContext
---@field scan_for_more_beacons boolean
---@field beacons table<integer, Rates.BeaconContext.SingleBeacon>
---@field searched_chunks table<Rates.BeaconContext.ChunkId, true>
---@field beacons_in_chunk table<Rates.BeaconContext.ChunkId, integer[]>

---@class (exact) Rates.Configuration.ProductionOptions
---@field load? number defaults to 1 (full load)
---@field use_pollution? boolean defaults to false (no pollution)
---@field solar_panel_mode? "day-and-night" | "average-and-buffer" defaults to "average-and-buffer"
---@field force? LuaForce used to calculate force-specific boni
---@field surface? Rates.Location used to add global effects on that surface
---@field annotations? Rates.Configuration.Annotation[] used to collect annotations related to production rates

---@alias Rates.Configuration.LocationId string | integer

---@alias Rates.Configuration.AmountTag "energy-source-input" | "energy-source-output" | "pollution" | "resource" | "mining-fluid" | "ingredient" | "product" | "infrastructure" | "import" | "export"
---@alias Rates.Configuration.AmountTagExtra number | string | "drain" | "depends-on-fuel"

---@class (exact) Rates.Configuration.Amount
---@field tag Rates.Configuration.AmountTag
---@field tag_extra? Rates.Configuration.AmountTagExtra
---@field node Rates.Node
---@field amount number

---@alias Rates.Configurations Rates.Configuration[]

---@class (exact) Rates.Configuration.ModuleEffects
---@field modules? Rates.Configuration.Module[]
---@field beacons? Rates.Configuration.Beacon[]
---@field local_effect? Effect

---@class (exact) Rates.Configuration.Module
---@field module LuaItemPrototype
---@field quality LuaQualityPrototype
---@field count integer

---@class (exact) Rates.Configuration.Beacon
---@field beacon LuaEntityPrototype
---@field quality LuaQualityPrototype
---@field count integer
---@field per_beacon_modules Rates.Configuration.Module[]

---@class Rates.Configuration.Annotation.Base
---@field type string

local registry = require("configuration-registry")
local util = require("configuration-util")
local energy_source = require("energy-source")
local math2d = require("math2d")

---@param type string
---@return string
local function interface_name(type)
    return "sw-rates/configuration/" .. type
end

---@param type Rates.Configuration.Type
local function register_one(type)
    local functions = {
        stats = type.stats and function()
            return type.stats
        end,
        fill_generated_temperatures = type.fill_generated_temperatures and function()
            local result = { fluids = {}, heat = {} } ---@type Rates.GeneratedTemperatures
            type.fill_generated_temperatures(result)
            return result
        end,
        fill_progression_locations = type.fill_progression_locations and function(options)
            local result = {} ---@type string[]
            type.fill_progression_locations(result, options)
            return result
        end,
        fill_progression = type.fill_progression and function(options)
            local result = {} ---@type Rates.Progression.Rules
            type.fill_progression(result, options)
            return result
        end,
        fill_basic_configurations = type.fill_basic_configurations and function(options)
            local result = {} ---@type Rates.Configurations
            type.fill_basic_configurations(result, options)
            return result
        end,
        affects_entity = type.affects_entity,
        get_from_entity = type.get_from_entity,
        modify_from_entity = type.modify_from_entity,
        analyze_flow = type.analyze_flow,
        get_id = type.get_id,
        gui_recipe = type.gui_recipe,
        gui_entity = type.gui_entity,
        gui_fuel = type.gui_fuel,
        gui_grouping = type.gui_grouping,
        get_production = type.get_production and function(conf, options)
            local result = {} ---@type Rates.Configuration.Amount[]
            type.get_production(conf, result, options)
            return result, options.annotations
        end,
        get_annotations = type.get_annotations,
        gui_annotation = type.gui_annotation
    }
    remote.add_interface(interface_name(type.type), functions)
    remote.call("sw-rates/configuration", "register_type", type.type, type.stats and type.stats.priority)
end

---@param types table<any, Rates.Configuration.Type>
local function register(types)
    for _, type in ipairs(types) do
        register_one(type)
    end
end

---@param text string
---@param pattern string
---@return string?
local function replace_end(text, pattern)
    if (string.sub(text, #text - #pattern + 1) == pattern) then
        return string.sub(text, 1, #text - #pattern)
    end
end

---@param node string
---@param replacement string
---@return string
---@overload fun(node: string[], replacement: string): string[]
local function unfold_prog(node, replacement)
    if (type(node) == "string") then
        local text = replace_end(node, "/*")
        if (text) then
            return text .. "/" .. replacement
        else
            return node
        end
    end

    local result = {}
    for _, n in ipairs(node) do
        result[#result + 1] = unfold_prog(n, replacement)
    end

    return result
end

---@param id string
---@param rule Rates.Progression.Rule
---@return Rates.Progression.Rules
local function unfold_rule(id, rule)
    if (not rule.multi) then
        return { [id] = rule }
    end

    local result = {} ---@type Rates.Progression.Rules

    for _, alt in ipairs(rule.multi) do
        local id2 = unfold_prog(id, alt)
        local pre = {}
        for _, node in ipairs(rule.pre) do
            pre[#pre + 1] = unfold_prog(node, alt)
        end

        local post = {}
        for _, node in ipairs(rule.post) do
            post[#post + 1] = unfold_prog(node, alt)
        end

        result[id2] = { pre = pre, post = post }
    end

    return result
end

---@param conf Rates.Configuration
---@return string
local function get_id(conf)
    local id = conf.id
    if (id) then
        return id
    end

    local logic = registry.get(conf.type)
    if (logic) then
        if (logic.get_id) then
            id = logic.get_id(conf)
        end
    else
        local interface = interface_name(conf.type)
        if (remote.interfaces[interface].get_id) then
            id = remote.call(interface, "get_id", conf) --[[@as string]]
        end
    end

    if (not id) then
        id = ""
    end

    if (conf.entity and conf.quality) then
        if (id ~= "") then
            id = conf.entity.name .. "(" .. conf.quality.name .. ")/" .. id
        else
            id = conf.entity.name .. "(" .. conf.quality.name .. ")"
        end
    end

    if (conf.module_effects) then
        for _, module in ipairs(conf.module_effects.modules or {}) do
            id = id .. "/m=" .. module.module.name .. "(" .. module.quality.name .. ")x" .. module.count
        end
        for _, beacon in ipairs(conf.module_effects.beacons or {}) do
            id = id .. "/b=" .. beacon.beacon.name .. "(" .. beacon.quality.name .. ")x" .. beacon.count
            for _, module in ipairs(beacon.per_beacon_modules) do
                id = id .. "/bm=" .. module.module.name .. "(" .. module.quality.name .. ")x" .. module.count
            end
        end
        local local_effect = conf.module_effects.local_effect
        if (local_effect) then
            local function add(name, prefix)
                local value = local_effect[name]
                if (value and value ~= 0) then
                    id = id .. prefix .. value
                end
            end
            add("consumption", "/lec=")
            add("speed", "/les=")
            add("productivity", "/lep=")
            add("pollution", "/lee=")
            add("quality", "/leq=")
        end
    end

    id = conf.type .. "/" .. id

    conf.id = id
    return id
end

---@param conf Rates.Configuration
---@return Rates.Gui.NodeDescription
local function gui_recipe(conf)
    local logic = registry.get(conf.type)
    if (logic) then
        if (logic.gui_recipe) then
            return logic.gui_recipe(conf)
        end
    else
        local interface = interface_name(conf.type)
        if (remote.interfaces[interface].gui_recipe) then
            return remote.call(interface, "gui_recipe", conf) --[[@as Rates.Gui.NodeDescription]]
        end
    end

    return {}
end

---@param gui Rates.Gui.NodeDescription
---@return Rates.Gui.NodeDescription
local function add_entity_number_format(gui)
    if (not gui.number_format) then
        gui.number_format = { unit = "#", factor = 1 }
    end

    return gui
end

---@param conf Rates.Configuration
---@return Rates.Gui.NodeDescription
local function gui_entity(conf)
    local logic = registry.get(conf.type)
    if (logic) then
        if (logic.gui_entity) then
            return add_entity_number_format(logic.gui_entity(conf))
        end
    else
        local interface = interface_name(conf.type)
        if (remote.interfaces[interface].gui_entity) then
            return add_entity_number_format(remote.call(interface, "gui_entity", conf) --[[@as Rates.Gui.NodeDescription]])
        end
    end

    if (conf.entity) then
        return add_entity_number_format({
            element = { type = "entity-with-quality", name = conf.entity.name, quality = conf.quality.name },
        })
    end

    return add_entity_number_format({
        icon = { sprite = "virtual-signal/signal-question-mark" },
        name = conf.id,
    })
end

---@param conf Rates.Configuration
---@return Rates.Gui.NodeDescription?
local function gui_fuel(conf)
    local logic = registry.get(conf.type)
    if (logic) then
        if (logic.gui_fuel) then
            return logic.gui_fuel(conf)
        end
    else
        local interface = interface_name(conf.type)
        if (remote.interfaces[interface].gui_fuel) then
            return remote.call(interface, "gui_fuel", conf) --[[@as Rates.Gui.NodeDescription]]
        end
    end

    if (conf.fuel) then
        return gui_entity(conf.fuel)
    end

    return nil
end

---@param conf Rates.Configuration
---@return Rates.Gui.GroupingDescription
local function gui_grouping(conf)
    local logic = registry.get(conf.type)
    if (logic) then
        if (logic.gui_grouping) then
            return logic.gui_grouping(conf)
        end
    else
        local interface = interface_name(conf.type)
        if (remote.interfaces[interface].gui_grouping) then
            return remote.call(interface, "gui_grouping", conf) --[[@as Rates.Gui.GroupingDescription]]
        end
    end

    local id
    if (logic) then
        if (logic.get_id) then
            id = logic.get_id(conf)
        end
    else
        local interface = interface_name(conf.type)
        if (remote.interfaces[interface].get_id) then
            id = remote.call(interface, "get_id", conf) --[[@as string]]
        end
    end

    if (not id) then
        id = ""
    end

    if (conf.entity and conf.quality) then
        if (id ~= "") then
            id = conf.entity.name .. "(" .. conf.quality.name .. ")/" .. id
        else
            id = conf.entity.name .. "(" .. conf.quality.name .. ")"
        end
    end

    id = conf.type .. "/" .. id
    ---@type Rates.Gui.GroupingDescription
    return { id = id }
end

---@param conf Rates.Configuration
---@param options Rates.Configuration.ProductionOptions
---@return Rates.Configuration.Amount[]
local function get_production(conf, options)
    local result = {} ---@type Rates.Configuration.Amount[]

    local logic = registry.get(conf.type)
    if (logic) then
        if (logic.get_production) then
            logic.get_production(conf, result, options)
        end
    else
        if (remote.interfaces[interface_name(conf.type)].get_production) then
            local original_annotations = options.annotations
            if (original_annotations) then
                options.annotations = {}
                local amounts, annotations = remote.call(interface_name(conf.type), "get_production", conf, options)
                result = amounts --[[@as Rates.Configuration.Amount[] ]]
                options.annotations = original_annotations
                for _, annotation in ipairs(annotations --[[@as Rates.Configuration.Annotation[] ]]) do
                    original_annotations[#original_annotations + 1] = annotation
                end
            else
                result = remote.call(interface_name(conf.type), "get_production", conf, options) --[[@as Rates.Configuration.Amount[] ]]
            end
        end
    end

    if (options.use_pollution and conf.entity) then
        util.calculate_constant_pollution(result, conf.entity, options.surface)
    end

    return result
end

---@param conf Rates.Configuration
---@return Rates.Configuration.Annotation[]
local function get_annotations(conf)
    local result = {} ---@type Rates.Configuration.Annotation[]

    if (conf.annotations) then
        for _, annotation in ipairs(conf.annotations or {}) do
            result[#result + 1] = annotation
        end
    end

    if (conf.type == "meta") then
        for _, child in ipairs(conf.children) do
            for _, annotation in ipairs(child.annotations or {}) do
                result[#result + 1] = annotation
            end
        end
    end

    for _, entry in ipairs(registry.get_all_types()) do
        local new_annotations = nil ---@type Rates.Configuration.Annotation[]?
        if (entry.logic) then
            if (entry.logic.get_annotations) then
                new_annotations = entry.logic.get_annotations(conf)
            end
        else
            if (remote.interfaces[interface_name(entry.type)].get_annotations) then
                new_annotations = remote.call(interface_name(entry.type), "get_annotations", conf) --[[@as Rates.Configuration.Annotation[]? ]]
            end
        end

        if (new_annotations) then
            for _, annotation in ipairs(new_annotations) do
                result[#result + 1] = annotation
            end
        end
    end

    return result
end

---@param annotation Rates.Configuration.Annotation
---@param conf Rates.Configuration
---@return Rates.Gui.AnnotationDescription
local function gui_annotation(annotation, conf)
    local result = nil
    local _, _, type, _ = string.find(annotation.type, "^([^/]+)/([^/]+)$")
    local logic = registry.get(type)
    if (logic) then
        if (logic.gui_annotation) then
            result = logic.gui_annotation(annotation, conf)
        end
    else
        if (remote.interfaces[interface_name(type)].gui_annotation) then
            result = remote.call(interface_name(type), "gui_annotation", annotation, conf) --[[@as Rates.Gui.AnnotationDescription? ]]
        end
    end

    if (result) then
        return result
    end

    ---@type Rates.Gui.AnnotationDescription
    return {
        text = annotation.type,
        severity = "information"
    }
end

---@param options Rates.Progression.Options
---@return string[]
local function get_progression_locations(options)
    local result = {} ---@type table<string, true>
    for _, entry in ipairs(registry.get_all_types()) do
        if (not options.blocked_types or not options.blocked_types[entry.type]) then
            local locations = {} ---@type string[]
            if (entry.logic) then
                if (entry.logic.fill_progression_locations) then
                    entry.logic.fill_progression_locations(locations, options)
                end
            else
                if (remote.interfaces[interface_name(entry.type)].fill_progression_locations) then
                    locations = remote.call(interface_name(entry.type), "fill_progression_locations", options) --[[@as string[] ]]
                end
            end

            for _, location in ipairs(locations) do
                result[location] = true
            end
        end
    end

    local arr = {} ---@type string[]
    for location, _ in pairs(result) do
        arr[#arr + 1] = location
    end

    return arr
end

---@param options Rates.Progression.Options
---@return Rates.Progression.Rules
local function get_progression(options)
    local result = {} ---@type Rates.Progression.Rules
    for _, entry in ipairs(registry.get_all_types()) do
        if (not options.blocked_types or not options.blocked_types[entry.type]) then
            local rules = {} ---@type Rates.Progression.Rules
            if (entry.logic) then
                if (entry.logic.fill_progression) then
                    entry.logic.fill_progression(rules, options)
                end
            else
                if (remote.interfaces[interface_name(entry.type)].fill_progression) then
                    rules = remote.call(interface_name(entry.type), "fill_progression", options) --[[@as Rates.Progression.Rules]]
                end
            end

            local n = 0
            local m = 0
            for id, rule in pairs(rules or {}) do
                m = m + 1
                for id2, rule2 in pairs(unfold_rule(id, rule)) do
                    n = n + 1
                    if (result[id2]) then
                        log("duplicate rule: " .. id2)
                    else
                        result[id2] = rule2
                    end
                end
            end
            log(entry.type .. ": " .. m .. " (" .. n .. ") rules")
        end
    end

    return result
end

---@param options Rates.Configuration.FillBasicOptions
---@return Rates.Configurations
local function get_basic_configurations(options)
    local result = {} ---@type Rates.Configurations
    for _, entry in ipairs(registry.get_all_types()) do
        local confs = {} ---@type Rates.Configurations
        if (entry.logic) then
            if (entry.logic.fill_basic_configurations) then
                entry.logic.fill_basic_configurations(confs, options)
            end
        else
            if (remote.interfaces[interface_name(entry.type)].fill_basic_configurations) then
                confs = remote.call(interface_name(entry.type), "fill_basic_configurations", options) --[[@as Rates.Configurations]]
            end
        end

        for _, conf in ipairs(confs) do
            result[#result + 1] = conf
        end
    end

    return result
end

---@class Rates.PrototypeCacheEntry
---@field get_from_entity { type: string, logic: Rates.Configuration.Type? }[]
---@field modify_from_entity { type: string, logic: Rates.Configuration.Type? }[]
---@field analyze_flow { type: string, logic: Rates.Configuration.Type? }[]

---@type table<string, Rates.PrototypeCacheEntry>
local type_cache = {}

---@param prototype LuaEntityPrototype
---@return Rates.PrototypeCacheEntry
local function get_types_for(prototype)
    local name = prototype.name
    local result = type_cache[name]
    if (not result) then
        result = {
            get_from_entity = {},
            modify_from_entity = {},
            analyze_flow = {},
        }
        type_cache[name] = result
        for _, entry in pairs(registry.get_all_types()) do
            local is_affected = true
            if (entry.logic) then
                if (entry.logic.affects_entity) then
                    is_affected = entry.logic.affects_entity(prototype)
                end

                if (is_affected) then
                    if (entry.logic.get_from_entity) then
                        result.get_from_entity[#result.get_from_entity + 1] = entry
                    end
                    if (entry.logic.modify_from_entity) then
                        result.modify_from_entity[#result.modify_from_entity + 1] = entry
                    end
                    if (entry.logic.analyze_flow) then
                        result.analyze_flow[#result.analyze_flow + 1] = entry
                    end
                end
            else
                local interface = interface_name(entry.type)
                local interfaces = remote.interfaces[interface]
                if (interfaces.affects_entity) then
                    is_affected = remote.call(interface, "affects_entity", prototype) --[[@as boolean]]
                end

                if (is_affected) then
                    if (interfaces.get_from_entity) then
                        result.get_from_entity[#result.get_from_entity + 1] = entry
                    end
                    if (interfaces.modify_from_entity) then
                        result.modify_from_entity[#result.modify_from_entity + 1] = entry
                    end
                    if (interfaces.analyze_flow) then
                        result.analyze_flow[#result.analyze_flow + 1] = entry
                    end
                end
            end
        end
    end

    return result
end

---@param entity LuaEntity
---@param conf Rates.Configuration
---@param options Rates.Configuration.FromEntityOptions.Internal
---@return Rates.Configuration
local function modify_from_entity(entity, conf, options)
    local types = get_types_for(options.entity).modify_from_entity
    for i = #types, 1, -1 do
        local entry = types[i]
        local result
        if (entry.logic) then
            result = entry.logic.modify_from_entity and
                entry.logic.modify_from_entity(entity, conf, options)
        else
            local interface = interface_name(entry.type)
            local beacon_context = options.beacon_context
            options.beacon_context = nil
            result = remote.interfaces[interface].modify_from_entity and
                remote.call(interface, "modify_from_entity", entity, conf, options) --[[@as Rates.Configuration?]]
            options.beacon_context = beacon_context
        end

        if (result) then
            result.id = nil
            conf = result
        end
    end

    return conf
end

---@param entity LuaEntity
---@param options Rates.Configuration.FromEntityOptions
---@return Rates.Configuration?
local function get_from_entity(entity, options)
    local use_ghosts = options.use_ghosts ~= false
    local data = util.get_useful_entity_data(entity, use_ghosts)
    if (not data) then
        return
    end

    ---@type Rates.Configuration.FromEntityOptions.Internal
    local options = {
        use_ghosts = use_ghosts,
        analyzer_inputs = options.analyzer_inputs,
        beacon_context = options.beacon_context,
        type = data.entity.type,
        entity = data.entity,
        quality = data.quality,
    }

    local result = nil
    for _, entry in ipairs(get_types_for(data.entity).get_from_entity) do
        if (entry.logic) then
            result = entry.logic.get_from_entity and entry.logic.get_from_entity(entity, options)
        else
            local interface = interface_name(entry.type)
            local beacon_context = options.beacon_context
            options.beacon_context = nil
            result = remote.interfaces[interface].get_from_entity and
                remote.call(interface, "get_from_entity", entity, options) --[[@as Rates.Configuration?]]
            options.beacon_context = beacon_context
        end

        if (result) then
            result.type = result.type or entry.type
            local fuel = energy_source.get_from_entity(entity, result, options)
            if (fuel) then
                result = {
                    type = "meta",
                    children = { result },
                    fuel = fuel
                } --[[@as Rates.Configuration.Meta]]
            end

            break
        end
    end

    if (result) then
        result = modify_from_entity(entity, result, options)

        if (result.type == "meta") then
            for i = 1, #result.children do
                result.children[i] = modify_from_entity(entity, result.children[i], options)
            end

            local scale_suggested_factors = false
            for i = #result.children, 1, -1 do
                if (result.children[i].type == "ignore") then
                    table.remove(result.children, i)
                    if (result.children_suggested_factors) then
                        table.remove(result.children_suggested_factors, i)
                        scale_suggested_factors = true
                    end
                end
            end

            if (#result.children == 0) then
                return
            end

            if (scale_suggested_factors) then
                local sum_of_ratios = 0
                for i = 1, #result.children_suggested_factors do
                    sum_of_ratios = sum_of_ratios + result.children_suggested_factors[i]
                end
                if (sum_of_ratios == 0) then
                    result.children_suggested_factors = nil
                end
                for i = 1, #result.children_suggested_factors do
                    result.children_suggested_factors[i] = result.children_suggested_factors[i] / sum_of_ratios
                end
            end
        end
    end

    if (result and result.type == "ignore") then
        return
    end

    return result
end

---@param entity LuaEntity
---@param inputs Rates.Analyzer.EntityInputs
---@return Rates.Analyzer.EntityOutputs
local function analyze_flow(entity, inputs)
    ---@type Rates.Analyzer.EntityOutputs?
    local result = nil
    local prototype = util.get_useful_entity_data(entity, true).entity
    for _, entry in ipairs(get_types_for(prototype).analyze_flow) do
        if (entry.logic) then
            result = entry.logic.analyze_flow and
                entry.logic.analyze_flow(entity, prototype, inputs)
        else
            local interface = interface_name(entry.type)
            result = remote.interfaces[interface].analyze_flow and
                remote.call(interface, "analyze_flow", entity, prototype, inputs) --[[@as Rates.Analyzer.EntityOutputs?]]
        end

        if (result) then
            break
        end
    end


    if (not result) then
        result = {}
    end

    energy_source.analyze_flow(entity, prototype, inputs, result)
    return result
end

---@return Rates.BeaconContext
local function create_beacon_context()
    ---@type Rates.BeaconContext
    return {
        scan_for_more_beacons = true,
        beacons = {},
        searched_chunks = {},
        beacons_in_chunk = {},
    }
end

return {
    register = register,
    get_id = get_id,
    gui_recipe = gui_recipe,
    gui_entity = gui_entity,
    gui_fuel = gui_fuel,
    gui_grouping = gui_grouping,
    get_production = get_production,
    get_annotations = get_annotations,
    gui_annotation = gui_annotation,
    get_progression_locations = get_progression_locations,
    get_progression = get_progression,
    get_basic_configurations = get_basic_configurations,
    get_from_entity = get_from_entity,
    analyze_flow = analyze_flow,
    create_beacon_context = create_beacon_context,
}
