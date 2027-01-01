-- Mauszeiger "Einsteigen": Mech Marines ausgewaehlt und Maus ueber APC oder Turm
do
    local vorher = WorldView.OnUpdateCursor
    local ZIELE = {
	uebmd0109 = true, 
	uebmd0107 = true,
	uebmd0110 = true,
	cskmdtl0200 = true,
 	cskmdtl0201 = true,
	cskmdtl0202 = true,
	cskmdtl0203 = true, 
	cskmdtl0204 = true, 
	cskmdtl0205 = true, 
	cskmdtl0207 = true,
	cskmdtl0300 = true,
	cskmdtl0303 = true,
	cskmdtl0303b = true,
	cskmdtl0303c = true,
	cskmdtl0304 = true,
	cskmdtl0304b = true,
	cskmdtl0306 = true,
	cskmdtl0307 = true,
	
	urbmd0105 = true,
	urbmd0106 = true,
	cskmdcl0200 = true
	}

    local function EinsteigenMoeglich()
        if import('/lua/ui/game/commandmode.lua').GetCommandMode()[1] then return false end
        local info = GetRolloverInfo()
        if not info or not info.blueprintId or not ZIELE[string.lower(info.blueprintId)] then return false end
        for k, u in GetSelectedUnits() or {} do
            if string.lower(u:GetBlueprint().BlueprintId) == 'uel0106' or string.lower(u:GetBlueprint().BlueprintId) == 'cskmdcl0100' or string.lower(u:GetBlueprint().BlueprintId) == 'cskmdcl0100b' then 
			return true 
			end
        end
        return false
    end

    WorldView.OnUpdateCursor = function(self)
        if not EinsteigenMoeglich() then return vorher(self) end
        local alt = self.Cursor
        self.Cursor = { import('/lua/ui/uiutil.lua').GetCursor('RULEUCC_CallTransport') }
        if not alt or alt[1] != self.Cursor[1] then self:ApplyCursor() end
		
		local version = tonumber( (string.gsub(string.gsub(GetVersion(), '1.5.', ''), '1.6.', '')) )

		if version < 3652 then 

		else
		local selection = GetSelectedUnits()
        local command_mode, command_data = unpack(CommandMode.GetCommandMode())     -- is set when we issue orders manually, try to build something, etc
        local orderViaMouse = self:GetRightMouseButtonOrder()                       -- is set when our mouse is over a hostile unit, reclaim, etc and not in command mode
        local holdAltToAttackMove = Prefs.GetFieldFromCurrentProfile('options').alt_to_force_attack_move

        -- process precedence hierarchy
        ---@type CommandCap | 'CommandHighlight'
        local order

        -- special override 
        if self.CursorOverride then
            order = self.CursorOverride

        -- special override
        elseif holdAltToAttackMove == 'On' and IsKeyDown(KeyCodeAlt) and not IsKeyDown(KeyCodeCtrl) and selection then
            order = 'RULEUCC_AttackAlt'

        -- usual order structure
        else
            -- 1. command mode
            if command_mode then
                order = command_data.cursor or command_data.name

                if order == 'RULEUCC_Attack' then
                    order = 'RULEUCC_AttackGround'
                end
            -- 2. then command highlighting
            elseif self:HasHighlightCommand() then
                order = 'CommandHighlight'
            -- 3. then whatever is below the mouse
            elseif orderViaMouse and orderViaMouse != 'RULEUCC_Move' then
                order = orderViaMouse
            -- 4. then if we hold alt, we'll show the attack cursor
            elseif IsKeyDown(KeyCodeAlt) and selection then
                order = 'RULEUCC_Attack'
            end
        end

        -- perform the action accordingly
        self:OnCursor(order)
		end
    end
end
