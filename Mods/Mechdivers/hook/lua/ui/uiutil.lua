local version = tonumber( (string.gsub(string.gsub(GetVersion(), '1.5.', ''), '1.6.', '')) )

if version < 3652 then -- All versions below 3652 don't have buildin global icon support, so we need to insert the icons by our own function



LOG('Mechdivers: [uiutil.lua '..debug.getinfo(1).currentline..'] - Gameversion is older then 3652. Hooking "UIFile" to add our own unit icons')

local MyUnitIdTable = {
   
 -- New Units
 
 -- Aeon
 
 -- Air
	  cskmdaa0100=true, 
 	  cskmdaa0303=true, 	
	  cskmdaa0306=true, 
	  cskmdaa0400=true, 	  
 
 -- Land
	  cskmdal0100=true,
  	  cskmdal0200=true,
	  cskmdal0201=true,
	  cskmdal0202=true,
	  cskmdal0203=true,
	  cskmdal0204=true,
	  cskmdal0205=true,
	  cskmdal0206=true,
	  cskmdal0207=true,
	  cskmdal0300=true,
	  cskmdal0301=true,
 	  cskmdal0306=true,
	  
-- Structures
	  -- Beacons --
	  uabmdsp01 = true,	  

	  uabmd0100=true, 
	  uabmd0101=true,	
	  uabmd0102=true, 
	  uabmd0200=true,	
	  uabmd0201=true,
	  uabmd0202=true,	  
	  uabmd0203=true,
	  uabmd0204=true,	
	  uabmd0205=true,	
	  uabmd0206=true,
	  uabmd0300=true,
	  uabmd0303=true,	
	  uabmd0400=true,	  	  
 
 -- UEF
 
 -- Modules
 	  gatling=true,
	  autocannon=true,
	  l_gatling=true,
	  r_gatling=true,
	  l_autocannon=true,
	  r_autocannon=true,
	  l_missilelauncher=true,
   	  r_missilelauncher=true,
	  l_antitankcannon=true,
   	  r_antitankcannon=true,
	  l_flamethrower=true,
   	  r_flamethrower=true,
	  l_shotgun=true,
   	  r_shotgun=true,
	  r_balisticshield=true,
	  l_balisticshield=true,
	  balisticshield=true,
	  
	  truck_heavygauss=true,
	  truck_heavymortar=true,
	  truck_aaflak=true,
	  truck_aasam=true,
	  truck_missilebattery=true,
	  truck_guidemissilelauncher=true,
	  
	  cskmdguidemissile01=true,
	  
 -- Air  	
   
      cskmdta0300=true,  
      cskmdta0301=true, 
	  
	  
	  cskmdta0301a=true,
	  cskmdta0301b=true, 
	  cskmdta0301c=true,
	  cskmdta0301d=true, 
	  cskmdta0301e=true,
	  
	  cskmdta0302=true, 
	  cskmdta0302b=true, 
	  cskmdta0302c=true,
	  cskmdta0302d=true, 
	  cskmdta0302e=true,
	  cskmdta0302f=true, 
	  cskmdta0302g=true, 
	  cskmdta0302h=true, 
	  cskmdta0302i=true, 
	  cskmdta0302j=true, 
	  cskmdta0303=true, 
	  cskmdta0303b=true,
	  cskmdta0303c=true,
	  cskmdta0303d=true,
	  cskmdta0303e=true,
	  cskmdta0400=true,
	  
 -- Land 
	  cskmdtl0200=true, 
	  cskmdtl0201=true, 
	  cskmdtl0202=true, 
	  cskmdtl0203=true, 
	  cskmdtl0204=true,
 	  cskmdtl0205=true, 
	  cskmdtl0206=true, 
	  cskmdtl0207=true, 
	  cskmdtl0300=true, 
	  cskmdtl0303=true, 
	  cskmdtl0304=true, 
	  cskmdtl0303b=true, 
	  cskmdtl0303c=true, 
	  cskmdtl0304b=true, 
	  cskmdtl0305=true, 
	  cskmdtl0306=true, 
	  cskmdtl0307=true, 
	  cskmdtl0308=true,
	  cskmdtl0309=true, 	  
	  cskmdtl0310=true, 
	  cskmdtl0311=true, 
	  cskmdtl0312=true, 
	  cskmdtl0313=true, 
		  
-- Structures

	  -- Beacons --
	  uebmdsp01 = true,	  

	  -- Bunkers --
	  uemdc1000=true,
	  uemdc1000b=true,

      -- Mines --
	  uebmd001=true,
	  uebmd002=true,
	  uebmd003=true,
	  uebmd004=true,
	  -----------
	  uebmd00100=true,
	  uebmd00101=true,
	  uebmd00202=true,
	  uebmd00203=true,
	  uebmd00204=true,
	  uebmd00205=true,
	  uebmd00300=true,
	  uebmd00301=true,
	  uebmd00302=true,
	  uebmd00303=true,
	  uebmd00300b=true,
	  uebmd00304=true,
	  uebmd00400=true,
	  uebmd00500=true,
	  uebmd00500b=true,
	  
	  uebmd0100=true,
	  uebmd0101=true,						
	  uebmd0102=true,
	  uebmd0102b=true,
	  uebmd0102c=true,
	  uebmd0102d=true,
	  uebmd0103=true,
	  uebmd0104=true,						
	  uebmd0105=true,	
	  uebmd0106=true,
	  uebmd0107=true,
	  uebmd0108=true,
	  uebmd0109=true,
	  uebmd0110=true,
	  uebmd0111=true,
	  uebmd0112=true,
	  uebmd0113=true,
	  uebmd0114=true,
	  
-- Cybran

 -- Air
 	  cskmdca0300=true, 
	  cskmdca0300b=true, 
	  cskmdca0301=true,
	  cskmdca0301b=true, 
	  cskmdca0302=true,	  
	  cskmdca0400=true,  
	  
 -- Land	
	  cskmdcl0100=true, 
	  cskmdcl0100b=true, 
	  cskmdcl0101=true, 
	  cskmdcl0102=true,
	  cskmdcl0102b=true,
	  cskmdcl0103=true, 
	  cskmdcl0104=true, 
	  cskmdcl0104b=true, 
	  cskmdcl0105=true, 
	  cskmdcl0105b=true,
	  cskmdcl0106=true, 
	  cskmdcl0107=true, 
	  cskmdcl0200=true,
	  cskmdcl0201=true, 
	  cskmdcl0202=true,
	  cskmdcl0202b=true, 	  
	  cskmdcl0203=true, 
	  cskmdcl0204=true, 
	  cskmdcl0205=true, 
	  cskmdcl0206=true,	
	  cskmdcl0207=true,	
	  cskmdcl0208=true,	
	  cskmdcl0209=true,	  
	  cskmdcl0300=true, 
	  cskmdcl0301=true, 
	  cskmdcl0302=true, 
	  cskmdcl0303=true, 
	  cskmdcl0304=true, 		  
	  cskmdcl0305=true, 
	  cskmdcl0306=true, 
	  cskmdcl0307=true, 		  
	  cskmdcl0308=true, 
	  cskmdcl0309=true, 
	  cskmdcl0310=true, 		  
	  cskmdcl0311=true,
	  cskmdcl0312=true,
	  cskmdcl0313=true, 
	  cskmdcl0314=true,
	  cskmdcl0315=true, 
	  cskmdcl0316=true,
	  cskmdcl0317=true, 	
	  cskmdcl0318=true, 	
	  cskmdcl0319=true,
	  cskmdcl0320=true, 	  
	  
-- Structures 
	  -- Beacons --
	  urbmdsp01 = true,	  

      -- Mines --
	  urbmd001=true,
	  
	  ----------- 
	  urbmd00100=true,
	  
	  urbmd0100=true,
	  urbmd0101=true,
	  urbmd0102=true,
	  urbmd0103=true,
	  urbmd0104=true,
	  urbmd0105=true,
	  urbmd0106=true,
	  urbmd0201=true,
	  urbmd0202=true,
	  urbmd0203=true,
	  urbmd0204=true,
	  urbmd0205=true,
	  urbmd0206=true,
	  urbmd0300=true,
	  urbmd0301=true,
	  urbmd0302=true,
	  urbmd0303=true,
	  urbmd0304=true,
	  urbmd0305=true,
	  urbmd0306=true,
	  urbmd0307=true,
	  
 -- Seraphim
 
 -- Land
 
 -- Air	
 
 -- Structures  
 
 -- Terminids
 
 -- Land
	tel0001=true,
	tel0101=true,
	tel0102=true,
	tel0103=true,
	tel0105=true,
	tel0106=true,
	tel0107=true,
	tel0201=true,
	tel0202=true,
	tel0203=true,
	
 -- Air	
	tea0101=true,
	tea0102=true,
	tea0103=true,
	tea0105=true,
	tea0107=true,
	
-- Naval
	tes0100=true,
	tes0103=true,
	tes0203=true,
	
 -- Structures  
 
    -- Mines --
	teb0001=true,
	
	-- Eggs --
	teb0100=true,
	
	-----------  
	teb0101=true,
	teb0102=true,
	teb0103=true,
	teb0201=true,
	teb1101=true,
	teb1102=true,
	teb1103=true,
	teb1105=true,
	teb1106=true,
	teb2101=true,
	teb2104=true,
	teb2104b=true,
	teb2109=true,
	teb3101=true,
	teb3102=true,
	teb5101=true,
}


-- Table for new Ability Icons

local MyOrderIdTable = {

	example_btn_over=true,
	example_btn_up=true,
	example_btn_over_sel=true,
	example_btn_up_sel=true,
	example_btn_dis=true,
	example_btn_dis_sel=true,
	example_btn_down=true,
	
}


	-- Adds icons to the engeneer/factory buildmenu
	local oldUIFile = UIFile
	function UIFile(filespec)
	local IconPath = ''
	if __active_mods then
        for id, mod in __active_mods do
            -- Unit Icons
            if DiskGetFileInfo(mod.location .. filespec) then
                IconPath = mod.location
                break
            end
        end
    end
	
	local skins = import('/lua/skins/skins.lua').skins
	local visitingSkin = currentSkin()
	local useSkin = currentSkin()
	local currentPath = skins[useSkin].texturesPath
	local origPath = currentPath

    if visitingSkin == nil or currentPath == nil then
        return nil
    end

    -- if current skin is default, then don't bother trying to look for it, just append the default dir
    if visitingSkin == 'default' then
        return currentPath .. filespec
    else
        while visitingSkin do
            local curFile = currentPath .. filespec
            if DiskGetFileInfo(curFile) then
                return curFile
            else
                visitingSkin = skins[visitingSkin].default
                if visitingSkin then currentPath = skins[visitingSkin].texturesPath end
            end
        end
    end
		
		local OrderIconName = string.gsub(filespec,'.dds','')
		OrderIconName = string.gsub(OrderIconName,'/game/orders/','')
		if MyOrderIdTable[OrderIconName] then
			local curfile =  IconPath .. filespec
			return curfile
		else
			local curfile =  IconPath .. filespec
			return curfile
		end
		local IconName = string.gsub(filespec,'_icon.dds','')
		IconName = string.gsub(IconName,'/icons/units/','')
		if MyUnitIdTable[IconName] then
			local curfile =  IconPath .. filespec
			return curfile
		else
			local curfile =  IconPath .. filespec
			return curfile
		end
		
		if not DiskGetFileInfo(filespec) then
                SPEW('[uiutil.lua, function UIFile()] - Unable to find file:'.. origPath .. filespec)
        end
		return filespec
	end
	
else 	
function UIFile(filespec, checkMods)
    if UIFileBlacklist[filespec] then return filespec end
    local skins = import('/lua/skins/skins.lua').skins
    local useSkin = currentSkin()
    local currentPath = skins[useSkin].texturesPath
    local origPath = currentPath
	
    if useSkin == nil or currentPath == nil then
        return nil
    end

    if not UIFileCache[currentPath .. filespec] then
        local found = false

        if useSkin == 'default' then
            found = currentPath .. filespec
        else
            while not found and useSkin do
                found = currentPath .. filespec
                if not DiskGetFileInfo(found) then
                    -- Check mods
                    local inmod = false
                    if checkMods then
                        if __active_mods then
                            for id, mod in __active_mods do
                                -- Unit Icons
                                if DiskGetFileInfo(mod.location .. filespec) then
                                    found = mod.location .. filespec
                                    inmod = true
                                    break
                                -- ACU Enhancements
                                elseif DiskGetFileInfo(mod.location .. currentPath .. filespec) then
                                    found = mod.location .. currentPath .. filespec
                                    inmod = true
                                    break
                                end
                            end
                        end
                    end

                    if not inmod then
                        found = false
                        useSkin = skins[useSkin].default
                        if useSkin then
                            currentPath = skins[useSkin].texturesPath
                        end
                    end
                end
            end
        end

        if not found then
            -- don't print error message if "filespec" is a valid path
            if not DiskGetFileInfo(filespec) then
                SPEW('[uiutil.lua, function UIFile()] - Unable to find file:'.. origPath .. filespec)
            end
            found = filespec
        end

        UIFileCache[origPath .. filespec] = found
    end
    return UIFileCache[origPath .. filespec]
end
	LOG('Mechdivers: [uiutil.lua '..debug.getinfo(1).currentline..'] - Gameversion is 3652 or newer. No need to insert the unit icons by our own function.')
end -- All versions below 3652 don't have buildin global icon support, so we need to insert the icons by our own function