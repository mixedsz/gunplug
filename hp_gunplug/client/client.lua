
local notify<const> = function(type, title, message, timeout, position)
    return lib.notify({
         title = title,
         description = message,
         type = type,
         duration = timeout,
         position = position
     })
 end



local getCooldown<const> = function(previousCooldownActive, previousCooldownTime)

    if not previousCooldownActive then 
        return {active = true, time = CONFIG.Cooldowns[CONFIG.Cooldown]}
    else 
        return {active = true, time = tonumber(previousCooldownTime)}
    end
end


local formatTime<const> = function(seconds)

    local days = math.floor(seconds / 86400)
    local hours = math.floor(seconds / 3600) % 24
    local minutes = math.floor(seconds / 60) % 60
    local seconds = seconds % 60


    if days > 0 then
        return ('%d days, %d hours, %d minutes, %d seconds'):format(days, hours, minutes, seconds)
    end

    if hours > 0 then
        return ('%d hours, %d minutes, %d seconds'):format(hours, minutes, seconds)
    end

    if minutes > 0 then
        return ('%d minutes, %d seconds'):format(minutes, seconds)
    end

    return ('%d seconds'):format(seconds)
end




local formatLabel<const> = function(ammo, ammoAmount, weapon, weaponAmount)
    
    if ammo then 
        return ('%s (%sx) + %s (%sx)'):format(ammo, ammoAmount, weapon, weaponAmount)
    end

    return ('%s (%sx)'):format(weapon, weaponAmount)
end

--- @param cooldown table
local formatDescription<const> = function(cooldown)
    return cooldown.active and ('Cooldown: %s'):format(formatTime(cooldown.time)) or 'No Cooldown'
end


--- @param item string
local formatIcon<const> = function(item)
    return item and ("nui://ox_inventory/web/images/%s.png"):format(item) or 'fas fa-gun'
end





RegisterCommand(CONFIG.Command.Name, function(source, args, rawCommand)

    local success, message = lib.callback.await("getFormattedPackageData", false)

    if not success then
        return notify('error', 'Error', message, 5000, 'top-right')
    end

    local newOptions = {}


    for _, item in ipairs(message) do
        local newOption = { 
            label = item.ID,
            description = 'Click to view the guns in this package',
            icon = 'fas fa-box',
            args = {
                guns = item.guns,
                packageId = item.ID

            }
        }

        table.insert(newOptions, newOption)
    end

    lib.setMenuOptions('gunplug_menu_main', newOptions)
    lib.showMenu('gunplug_menu_main')
end, false)

lib.registerMenu({
    id = 'gunplug_menu_guns',
    title = CONFIG.MenuTitles.packageMenu,
    position = 'bottom-right',
    options = {}
}, function(selected, scrollIndex, args)
    if selected then 
        local item = { 
            weapon = args.weapon,
            ammo = args.ammo,
            cooldown = getCooldown(args.cooldown.active, args.cooldown.time),
            type = args.type
        }

        local success, message = lib.callback.await("claimItem", false, item, args.packageId)

        if not success then
            return notify('error', 'Error', message, 5000, 'top-right')
        end

        notify('success', 'Success', message, 5000, 'top-right')

    end
end)


lib.registerMenu({
    id = 'gunplug_menu_main',
    title = CONFIG.MenuTitles.packagesMenu,
    position = 'bottom-right',
    options = {}
}, function(selected, scrollIndex, args)
    if selected then 
        local newOptions = {}

        for _, item in ipairs(args.guns) do
            local label = formatLabel(item.ammo and item.ammo.item or nil, item.ammo and item.ammo.amount or nil, item.weapon.item, item.weapon.amount)
            local description = formatDescription(item.cooldown)
            local icon = formatIcon(item.weapon.item or item.ammo.item)

            local newOption = { 
                label = label,
                description = description,
                icon = icon,
                args = {
                    weapon = item.weapon,
                    ammo = item.ammo,
                    type = item.type,
                    cooldown = {
                        active = item.cooldown.active,
                        time = item.cooldown.time
                    },
                    packageId = args.packageId
                }
            }

            table.insert(newOptions, newOption)
        end

        lib.setMenuOptions('gunplug_menu_guns', newOptions)
        lib.showMenu('gunplug_menu_guns')
    end
end)
