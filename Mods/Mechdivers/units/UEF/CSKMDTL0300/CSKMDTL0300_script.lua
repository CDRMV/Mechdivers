#****************************************************************************
#**
#**  File     :  /cdimage/units/UEL0111/UEL0111_script.lua
#**  Author(s):  John Comes, David Tomandl, Jessica St. Croix
#**
#**  Summary  :  UEF Mobile Missile Launcher Script
#**
#**  Copyright © 2005 Gas Powered Games, Inc.  All rights reserved.
#****************************************************************************

local TLandUnit = import('/lua/defaultunits.lua').MobileUnit
local TDFMachineGunWeapon = import('/lua/terranweapons.lua').TDFMachineGunWeapon
local TDFGaussCannonWeapon = import('/lua/terranweapons.lua').TDFGaussCannonWeapon
local RAMPEN = { { 'Rampe', 135 } }          -- eine Heckrampe; Winkel passt zum Modell
local FUSS = -1.30      -- Fuss der offenen Rampe (nach hinten ist negativ)
local OBEN = -0.80      -- Oberkante der Rampe = Heckoeffnung
local REICHWEITE = 9
-- Stellplaetze in Spielkoordinaten (x quer, z nach vorn); Schieber fahren den Platz-Knochen die Rampe entlang
local PLATZ = { { -0.19, 0.05 }, { 0.19, 0.05 }, { -0.19, -0.26 }, { 0.19, -0.26 }, { -0.19, -0.57 }, { 0.19, -0.57 }, { -0.19, -0.57 }, { 0.19, -0.57 },{ -0.19, -0.57 }, { 0.19, -0.57 }}
local PLAETZE = table.getn(PLATZ)
local FRACHT_ID = 'uel0106'       -- nur Mech Marines
local DECK = 0.145
local FAHRT = 1.5

CSKMDTL0300 = Class(TLandUnit) {

    Weapons = {
        LMG = Class(TDFMachineGunWeapon) {},
		RMG = Class(TDFMachineGunWeapon) {},
		ACGun = Class(TDFGaussCannonWeapon) {
		PlayFxMuzzleSequence = function(self, muzzle)
		TDFGaussCannonWeapon.PlayFxMuzzleSequence(self, muzzle)
		if muzzle == 'AC_Muzzle' then
		CreateAttachedEmitter(self.unit, 'AC_Shell', self.unit:GetArmy(), '/mods/Mechdivers/effects/emitters/autocannon_shell_01_emit.bp')
		end
		end,
		},
    },

	OnStopBeingBuilt = function(self,builder,layer)
		TLandUnit.OnStopBeingBuilt(self,builder,layer)
		self:RemoveCommandCap('RULEUCC_Transport')
		if not self.AnimationManipulator then
            self.AnimationManipulator = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator)
        end
		self.AnimationManipulator:PlayAnim('/Mods/Mechdivers/units/UEF/CSKMDTL0300/CSKMDTL0300_Door.sca', false):SetRate(0)
		if not self.AnimationManipulator2 then
            self.AnimationManipulator2 = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator2)
        end
		self.AnimationManipulator2:PlayAnim('/Mods/Mechdivers/units/UEF/CSKMDTL0300/CSKMDTL0300_LMG_Unpack.sca', false):SetRate(0)
		if not self.AnimationManipulator3 then
            self.AnimationManipulator3 = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator3)
        end
		self.AnimationManipulator3:PlayAnim('/Mods/Mechdivers/units/UEF/CSKMDTL0300/CSKMDTL0300_RMG_Unpack.sca', false):SetRate(0)
		ChangeState(self, self.IdleState)
		local number = 0
		if self:GetAIBrain().BrainType == 'Human' then
			self.AnimationManipulator2:SetRate(-1)
			self.AnimationManipulator3:SetRate(-1)
			BotMesh = '/mods/Mechdivers/Decorations/T1Bot_mesh'
			self.Bot = import('/lua/sim/Entity.lua').Entity()
			self.Bot:AttachBoneTo( -1, self, 'L_MG_Attachpoint' )
			self.Bot:SetMesh(BotMesh)
			self.Bot:SetDrawScale(0.0625)
			self.Bot:SetVizToAllies('Never')
			self.Bot:SetVizToNeutrals('Never')
			self.Bot:SetVizToEnemies('Never')
			self.Bot2 = import('/lua/sim/Entity.lua').Entity()
			self.Bot2:AttachBoneTo( -1, self, 'R_MG_Attachpoint' )
			self.Bot2:SetMesh(BotMesh)
			self.Bot2:SetDrawScale(0.0625)
			self.Bot2:SetVizToAllies('Never')
			self.Bot2:SetVizToNeutrals('Never')
			self.Bot2:SetVizToEnemies('Never')
			self:SetWeaponEnabledByLabel('LMG', false)
			self:SetWeaponEnabledByLabel('RMG', false)
			ForkThread(function()
			while true do
			if not self.Dead and self:GetCurrentLayer() == 'Land' then
			local units = self:GetCargo()
			if table.getn(units) >= 10 then
			if number == 0 then
			self:AddBuildRestriction(categories.BUILDBYAMMC)
			number = 1
			end
			else
			if number == 1 then
			self:RemoveBuildRestriction(categories.BUILDBYAMMC)
			number = 0
			end
			end
			if units[1] and units[2] then
			self.AnimationManipulator2:SetRate(1)
			WaitFor(self.AnimationManipulator2)
			self.AnimationManipulator3:SetRate(1)
			WaitFor(self.AnimationManipulator3)
			self.Bot:SetVizToAllies('Intel')
			self.Bot:SetVizToNeutrals('Intel')
			self.Bot:SetVizToEnemies('Intel')
			self.Bot2:SetVizToAllies('Intel')
			self.Bot2:SetVizToNeutrals('Intel')
			self.Bot2:SetVizToEnemies('Intel')
			self:SetWeaponEnabledByLabel('LMG', true)
			self:SetWeaponEnabledByLabel('RMG', true)
			elseif units[1] == nil and units[2] == nil then
			self.Bot:SetVizToAllies('Never')
			self.Bot:SetVizToNeutrals('Never')
			self.Bot:SetVizToEnemies('Never')
			self.Bot2:SetVizToAllies('Never')
			self.Bot2:SetVizToNeutrals('Never')
			self.Bot2:SetVizToEnemies('Never')
			self.AnimationManipulator2:SetRate(-1)
			WaitFor(self.AnimationManipulator2)
			self.AnimationManipulator3:SetRate(-1)
			WaitFor(self.AnimationManipulator3)
			self:SetWeaponEnabledByLabel('LMG', false)
			self:SetWeaponEnabledByLabel('RMG', false)
			elseif units[1] and units[2] == nil then
			self.Bot2:SetVizToAllies('Never')
			self.Bot2:SetVizToNeutrals('Never')
			self.Bot2:SetVizToEnemies('Never')
			self.AnimationManipulator2:SetRate(1)
			self.AnimationManipulator3:SetRate(-1)
			WaitFor(self.AnimationManipulator2)
			WaitFor(self.AnimationManipulator3)
			self.Bot:SetVizToAllies('Intel')
			self.Bot:SetVizToNeutrals('Intel')
			self.Bot:SetVizToEnemies('Intel')
			self:SetWeaponEnabledByLabel('LMG', true)
			self:SetWeaponEnabledByLabel('RMG', false)
			elseif units[1] == nil and units[2] then
			self.Bot:SetVizToAllies('Never')
			self.Bot:SetVizToNeutrals('Never')
			self.Bot:SetVizToEnemies('Never')
			self.AnimationManipulator2:SetRate(-1)
			self.AnimationManipulator3:SetRate(1)
			WaitFor(self.AnimationManipulator2)
			WaitFor(self.AnimationManipulator3)
			self.Bot2:SetVizToAllies('Intel')
			self.Bot2:SetVizToNeutrals('Intel')
			self.Bot2:SetVizToEnemies('Intel')
			self:SetWeaponEnabledByLabel('LMG', false)
			self:SetWeaponEnabledByLabel('RMG', true)
			end
			else
			
			end
			WaitSeconds(0.1)
			end
			end)
		elseif self:GetAIBrain().BrainType == 'AI' then
			self.AnimationManipulator2:SetRate(1)
			self.AnimationManipulator3:SetRate(1)
			BotMesh = '/mods/Mechdivers/Decorations/T1Bot_mesh'
			self.Bot = import('/lua/sim/Entity.lua').Entity()
			self.Bot:AttachBoneTo( -1, self, 'L_MG_Attachpoint' )
			self.Bot:SetMesh(BotMesh)
			self.Bot:SetDrawScale(0.0625)
			self.Bot:SetVizToAllies('Intel')
			self.Bot:SetVizToNeutrals('Intel')
			self.Bot:SetVizToEnemies('Intel')
			self.Bot2 = import('/lua/sim/Entity.lua').Entity()
			self.Bot2:AttachBoneTo( -1, self, 'R_MG_Attachpoint' )
			self.Bot2:SetMesh(BotMesh)
			self.Bot2:SetDrawScale(0.0625)
			self.Bot2:SetVizToAllies('Intel')
			self.Bot2:SetVizToNeutrals('Intel')
			self.Bot2:SetVizToEnemies('Intel')
			self:SetWeaponEnabledByLabel('LMG', true)
			self:SetWeaponEnabledByLabel('RMG', true)
        end	
        self.Fracht = {}
        self.Rampen = {}
        self.Schieber = {}
        self.Dreher = {}
        self.Kommen = {}
        self.Reihe = {}
		self.Platz = 0
        self.Trash:Add(ForkThread(self.Wachen, self))
        for i = 1, PLAETZE do
            self.Schieber[i] = CreateSlider(self, 'Platz' .. i, 0, 0, 0, FAHRT)
            self.Trash:Add(self.Schieber[i])
            self.Dreher[i] = CreateRotator(self, 'Dreh' .. i, 'y', 0, 300)
            self.Trash:Add(self.Dreher[i])
        end
        for i, r in RAMPEN do
            self.Rampen[i] = CreateRotator(self, r[1], 'x', 0, 110)
            self.Trash:Add(self.Rampen[i])
        end
    end,
		
		
	OnLayerChange = function(self, new, old)
		TLandUnit.OnLayerChange(self, new, old)
			ForkThread(function()
			if new == 'Land' then

			elseif new == 'Seabed' then
			local units = self:GetCargo()
			if units[1] and units[2] then
			self.Bot:SetVizToAllies('Never')
			self.Bot:SetVizToNeutrals('Never')
			self.Bot:SetVizToEnemies('Never')
			self.Bot2:SetVizToAllies('Never')
			self.Bot2:SetVizToNeutrals('Never')
			self.Bot2:SetVizToEnemies('Never')
			self.AnimationManipulator2:SetRate(-1)
			WaitFor(self.AnimationManipulator2)
			self.AnimationManipulator3:SetRate(-1)
			WaitFor(self.AnimationManipulator3)
			self:SetWeaponEnabledByLabel('LMG', false)
			self:SetWeaponEnabledByLabel('RMG', false)
			elseif units[1] == nil and units[2] == nil then
			self.Bot:SetVizToAllies('Never')
			self.Bot:SetVizToNeutrals('Never')
			self.Bot:SetVizToEnemies('Never')
			self.Bot2:SetVizToAllies('Never')
			self.Bot2:SetVizToNeutrals('Never')
			self.Bot2:SetVizToEnemies('Never')
			self.AnimationManipulator2:SetRate(-1)
			WaitFor(self.AnimationManipulator2)
			self.AnimationManipulator3:SetRate(-1)
			WaitFor(self.AnimationManipulator3)
			self:SetWeaponEnabledByLabel('LMG', false)
			self:SetWeaponEnabledByLabel('RMG', false)
			elseif units[1] and units[2] == nil then
			self.Bot:SetVizToAllies('Never')
			self.Bot:SetVizToNeutrals('Never')
			self.Bot:SetVizToEnemies('Never')
			self.Bot2:SetVizToAllies('Never')
			self.Bot2:SetVizToNeutrals('Never')
			self.Bot2:SetVizToEnemies('Never')
			self.AnimationManipulator2:SetRate(-1)
			WaitFor(self.AnimationManipulator2)
			self.AnimationManipulator3:SetRate(-1)
			WaitFor(self.AnimationManipulator3)
			self:SetWeaponEnabledByLabel('LMG', false)
			self:SetWeaponEnabledByLabel('RMG', false)
			elseif units[1] == nil and units[2] then
			self.Bot:SetVizToAllies('Never')
			self.Bot:SetVizToNeutrals('Never')
			self.Bot:SetVizToEnemies('Never')
			self.Bot2:SetVizToAllies('Never')
			self.Bot2:SetVizToNeutrals('Never')
			self.Bot2:SetVizToEnemies('Never')
			self.AnimationManipulator2:SetRate(-1)
			WaitFor(self.AnimationManipulator2)
			self.AnimationManipulator3:SetRate(-1)
			WaitFor(self.AnimationManipulator3)
			self:SetWeaponEnabledByLabel('LMG', false)
			self:SetWeaponEnabledByLabel('RMG', false)
			end
			self:RemoveToggleCap('RULEUTC_SpecialToggle')
			end
			end)
	end,
	
	
Rampe = function(self, unten)
        for i, r in RAMPEN do
            self.Rampen[i]:SetGoal(unten and r[2] or 0)
        end
    end,

    -- Einladen: Fahrzeug auswaehlen und den Transporter anklicken (Befehl "Bewachen"). Knopf: ausladen.
    OnScriptBitSet = function(self, bit)
if bit == 7 then self:Entladen() end
    end,
    OnScriptBitClear = function(self, bit)
        if bit == 7 then self:Entladen() end
    end,

    Entladen = function(self)
        if self.Entlaedt then return end
        self.Entlaedt = true
        self.Kommen = {}
        self.Reihe = {}
        self.Trash:Add(ForkThread(self.Ausladen, self))
    end,

    -- ohne Basisfunktion: die wuerde beim Marine die Transport-Faltanimation abspielen
    OnTransportDetach = function(self, attachBone, unit)
        self:MarkWeaponsOnTransport(unit, false)
    end,

    Passt = function(self, v)
        if v == self or v:IsDead() or v.AufDeck or v:GetArmy() ~= self:GetArmy() then return false end
        if v:GetFractionComplete() < 1 or v:IsUnitState('Attached') then return false end
        return string.lower(v:GetUnitId()) == FRACHT_ID
    end,

    -- Platz-Knochen nach (x, hoehe, z) im Fahrzeug schieben und warten
    Schiebe = function(self, i, x, y, z, tempo)
        local s = self.Schieber[i]
        s:SetSpeed(tempo or FAHRT)
        s:SetGoal(x - PLATZ[i][1], y - DECK, z - PLATZ[i][2])
        WaitFor(s)
    end,
	
	BauSchiebe = function(self, i, x, y, z, tempo)
        local s = self.Schieber[i]
        s:SetSpeed(tempo or FAHRT)
        s:SetGoal(x - PLATZ[i][1], y - DECK, z - PLATZ[i][2])
    end,

    Freier = function(self)
        for i = 1, PLAETZE do
            local v = self.Fracht[i]
            if not v or v:IsDead() then return i end
        end
        return nil
    end,

    -- freier Platz, der vorderste zuerst (laeuft durch niemanden durch)
    PlatzFuer = function(self)
        for i = 1, PLAETZE do                       -- vorderste Plaetze zuerst
            local v = self.Fracht[i]
            if not v or v:IsDead() then return i end
        end
        return nil
    end,

    -- k-ter Wartepunkt: hintereinander von der Rampe weg
    Wartepunkt = function(self, k)
        local r = self:GetPosition('Hinten')
        local m = self:GetPosition()
        local dx, dz = r[1] - m[1], r[3] - m[3]
        local lang = math.sqrt(dx * dx + dz * dz)
        local ab = (k - 1) * 1.1
        return { r[1] + dx / lang * ab, r[2], r[3] + dz / lang * ab }
    end,

    -- nimmt an Bord, wer den Befehl auf den Transporter bekommen hat: Platz fuer Platz der Reihe nach
    Wachen = function(self)
        local ruhe = 0
        while not self:IsDead() do
            if not self.Entlaedt then
                local belegt = 0
                for i = 1, PLAETZE do
                    local f = self.Fracht[i]
                    if f and not f:IsDead() then belegt = belegt + 1 end
                end
                -- neue Anwaerter, die naechsten zuerst
                local neue = {}
                for k, v in self:GetGuards() do
                    if self:Passt(v) and not self.Kommen[v:GetEntityId()]
                        and VDist3(v:GetPosition(), self:GetPosition()) < REICHWEITE then
                        table.insert(neue, { v = v, weit = VDist3(v:GetPosition(), self:GetPosition()), zeit = 0 })
                    end
                end
                table.sort(neue, function(x, y) return x.weit < y.weit end)
                for k, e in neue do
                    if belegt + table.getn(self.Reihe) < PLAETZE then
                        self.Kommen[e.v:GetEntityId()] = true
                        table.insert(self.Reihe, e)
                        IssueClearCommands({ e.v })
                        IssueMove({ e.v }, self:Wartepunkt(table.getn(self.Reihe)))
                    end
                end
                -- Ungueltige aus der Reihe nehmen, dann aufruecken lassen
                for k = table.getn(self.Reihe), 1, -1 do
                    local e = self.Reihe[k]
                    if not self:Passt(e.v) or e.zeit > 80 then
                        self.Kommen[e.v:GetEntityId()] = nil
                        table.remove(self.Reihe, k)
                    end
                end
                if table.getn(self.Reihe) > 0 then
                    ruhe = 0
                    self:Rampe(true)
                    local erster = self.Reihe[1]
                    erster.zeit = erster.zeit + 1
                    for k, e in self.Reihe do
                        if e.v:IsIdleState() and VDist3(e.v:GetPosition(), self:Wartepunkt(k)) > 0.6 then
                            IssueMove({ e.v }, self:Wartepunkt(k))
                        end
                    end
                    local platz = self:PlatzFuer()
                    if platz and VDist3(erster.v:GetPosition(), self:Wartepunkt(1)) < 1.3 then
                        table.remove(self.Reihe, 1)
                        self.Kommen[erster.v:GetEntityId()] = nil
                        self:Aufnehmen(erster.v, platz)
                        for k, e in self.Reihe do                   -- aufruecken
                            if not e.v:IsDead() then
                                IssueClearCommands({ e.v })
                                IssueMove({ e.v }, self:Wartepunkt(k))
                            end
                        end
                    end
                elseif ruhe < 8 then
                    ruhe = ruhe + 1
                    if ruhe == 8 then self:Rampe(false) end
                end
            end
            WaitTicks(5)
        end
    end,

    -- Laufanimation des Marines an/aus, Tempo passend zum Schieben
    Lauf = function(self, v, an)
        if v:IsDead() then return end
        if v.Lauf then
            v.Lauf:Destroy()
            v.Lauf = nil
        end
        if an then
            local bp = v:GetBlueprint()
            v.Lauf = CreateAnimator(v)
            v.Lauf:PlayAnim(bp.Display.AnimationWalk, true)
            v.Lauf:SetRate((bp.Display.AnimationWalkRate or 1) * FAHRT / bp.Physics.MaxSpeed)
            v.Trash:Add(v.Lauf)
        end
    end,

    Aufnehmen = function(self, v, platz)
        local x, z = PLATZ[platz][1], PLATZ[platz][2]
        self:Schiebe(platz, x, 0.01, FUSS, 100)        -- Knochen an den Fuss der Rampe
        if self:Passt(v) and not self.Entlaedt then
            IssueClearCommands({ v })
            v.AufDeck = true
            v:AttachBoneTo(-2, self, 'Dreh' .. platz)
            self.Fracht[platz] = v
            self:Lauf(v, true)
            self:Schiebe(platz, x, DECK, OBEN)         -- Rampe hoch
            self:Schiebe(platz, x, DECK, z)
            self:Lauf(v, false)
        end
    end,
	
	BauAufnehmen = function(self, v, platz)
        local x, z = PLATZ[platz][1], PLATZ[platz][2]
        v.AufDeck = true
        v:AttachBoneTo(-2, self, 'Dreh' .. platz)
        self.Fracht[platz] = v
        self:BauSchiebe(platz, x, DECK, z)
    end,

    Ausladen = function(self)
        IssueClearCommands({ self })
        WaitSeconds(1.5)                                  -- laufende Auffahrt zu Ende kommen lassen
        self:Rampe(true)
        WaitSeconds(1)
        for i = PLAETZE, 1, -1 do
            local v = self.Fracht[i]
            if v and not v:IsDead() then
				v:ShowBone(0,true)
                self:Lauf(v, true)
                self.Dreher[i]:SetSpeed(300)
                self.Dreher[i]:SetGoal(180)                           -- erst umdrehen
                WaitFor(self.Dreher[i])
                self:Schiebe(i, 0, DECK, OBEN)                        -- vorwaerts zur Rampe
                self:Schiebe(i, 0, 0.01, FUSS)                        -- Rampe runter
                self:Lauf(v, false)
                local blick = v:GetOrientation()                      -- schaut nach hinten raus
                v:DetachFrom(true)
				local bp = v:GetBlueprint()
				v:SetCollisionShape('Box', 0,0,0, bp.SizeX, bp.SizeY, bp.SizeZ)
                v.AufDeck = nil
                local p, m = self:GetPosition('Hinten'), self:GetPosition()
                Warp(v, p, blick)
                IssueClearCommands({ v })
                IssueMove({ v }, { p[1] + (p[1] - m[1]) * (0.4 + (PLAETZE - i + 1) * 0.4), p[2], p[3] + (p[3] - m[3]) * (0.4 + (PLAETZE - i + 1) * 0.4) })
                WaitSeconds(0.6)
            end
            self:Schiebe(i, PLATZ[i][1], DECK, PLATZ[i][2], 100)
            self.Dreher[i]:SetSpeed(10000)
            self.Dreher[i]:SetGoal(0)
            self.Fracht[i] = nil
			self:RemoveBuildRestriction(categories.BUILDBYAMMC)
			ChangeState(self, self.IdleState)
        end
		self:RequestRefreshUI()
        WaitSeconds(1)
        self:Rampe(false)
        self.Entlaedt = nil
    end,

    OnKilled = function(self, instigator, type, overkillRatio)
		ForkThread(function()
		if self.Bot then
		self.Bot:Destroy()
		end
		if self.Bot2 then
		self.Bot2:Destroy()
		end
		
		if self:GetCurrentLayer() == 'Land' then
		for i = 1, PLAETZE do
            local v = self.Fracht and self.Fracht[i]
            if v and not v:IsDead() then
                 v:Destroy()
            end
        end
		end	
        self.Dead = true
    
        local bp = self:GetBlueprint()
        if self:GetCurrentLayer() == 'Water' and bp.Physics.MotionType == 'RULEUMT_Hover' then
            self:PlayUnitSound('HoverKilledOnWater')
        end
        
        if self:GetCurrentLayer() == 'Land' and bp.Physics.MotionType == 'RULEUMT_AmphibiousFloating' then
            --Handle ships that can walk on land...
            self:PlayUnitSound('AmphibiousFloatingKilledOnLand')
        else
            self:PlayUnitSound('Killed')
        end
        

        #If factory, destory what I'm building if I die
        if EntityCategoryContains(categories.FACTORY, self) then
            if self.UnitBeingBuilt and not self.UnitBeingBuilt:IsDead() and self.UnitBeingBuilt:GetFractionComplete() != 1 then
                self.UnitBeingBuilt:Kill()
            end
        end

        if self.PlayDeathAnimation and not self:IsBeingBuilt() then
            self:ForkThread(self.PlayAnimationThread, 'AnimationDeath')
            self:SetCollisionShape('None')
        end
        self:OnKilledVO()
        self:DoUnitCallbacks( 'OnKilled' )
        self:DestroyTopSpeedEffects()

        if self.UnitBeingTeleported and not self.UnitBeingTeleported:IsDead() then
            self.UnitBeingTeleported:Destroy()
            self.UnitBeingTeleported = nil
        end

        #Notify instigator that you killed me.
        if instigator and IsUnit(instigator) then
            instigator:OnKilledUnit(self)
        end
        if self.DeathWeaponEnabled != false then
            self:DoDeathWeapon()
        end
        self:DisableShield()
        self:DisableUnitIntel()
        self:ForkThread(self.DeathThread, overkillRatio , instigator)
		end)
    end,
	
	
	BuildAttachBone = 'Build_Attachpoint',

    OnFailedToBuild = function(self)
        TLandUnit.OnFailedToBuild(self)
        ChangeState(self, self.IdleState)
    end,

    IdleState = State {
        Main = function(self)
            self:SetBusy(false)
        end,

        OnStartBuild = function(self, unitBuilding, order)
            TLandUnit.OnStartBuild(self, unitBuilding, order)
            self.UnitBeingBuilt = unitBuilding
			self.Platz = self.Platz + 1
			self:BauAufnehmen(self.UnitBeingBuilt, self.Platz)
            ChangeState(self, self.BuildingState)	
        end,
    },

    BuildingState = State {
        Main = function(self)
            local unitBuilding = self.UnitBeingBuilt
			unitBuilding:HideBone(0,true)
            self:SetBusy(true)
            local bone = self.BuildAttachBone
            self.UnitDoneBeingBuilt = false
        end,

        OnStopBuild = function(self, unitBeingBuilt)
            TLandUnit.OnStopBuild(self, unitBeingBuilt)
            ChangeState(self, self.FinishedBuildingState)
        end,
    },

    FinishedBuildingState = State {
        Main = function(self)
            self:SetBusy(true)
            local unitBuilding = self.UnitBeingBuilt
            if self:TransportHasAvailableStorage() then
				self:AddUnitToStorage(unitBuilding)
				local units = self:GetCargo()
				if table.getn(units) >= 10 then
					self:AddBuildRestriction(categories.BUILDBYAMMC)
					self.Platz = 0
				end
            else
                local worldPos = self:CalculateWorldPositionFromRelative({0, 0, -20})
                IssueMoveOffFactory({unitBuilding}, worldPos)
            end
            self:SetBusy(false)
            self:RequestRefreshUI()
            ChangeState(self, self.IdleState)
        end,
    },
	
}

TypeClass = CSKMDTL0300