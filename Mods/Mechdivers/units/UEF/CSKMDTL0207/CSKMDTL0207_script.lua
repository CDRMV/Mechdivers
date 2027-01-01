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
local TMobileKamikazeBombWeapon = import('/mods/Mechdivers/lua/CSKMDWeapons.lua').TMobileKamikazeBombWeapon
local explosion = import('/lua/defaultexplosions.lua')
local CreateDeathExplosion = explosion.CreateDefaultHitExplosionAtBone
local EffectTemplate = import('/lua/EffectTemplates.lua')
local RandomFloat = import('/lua/utilities.lua').GetRandomFloat
local RAMPEN = { { 'Clap', -107 } }          -- eine Heckrampe; Winkel passt zum Modell
local FUSS = -1.30      -- Fuss der offenen Rampe (nach hinten ist negativ)
local OBEN = -0.80      -- Oberkante der Rampe = Heckoeffnung
local REICHWEITE = 9
-- Stellplaetze in Spielkoordinaten (x quer, z nach vorn); Schieber fahren den Platz-Knochen die Rampe entlang
local PLATZ = { { 0, 0 }, }
local PLAETZE = table.getn(PLATZ)
local FRACHT_ID = 'uel0106'       -- nur Mech Marines
local DECK = 0.145
local FAHRT = 1.5

CSKMDTL0207 = Class(TLandUnit) {

    Weapons = {
        Flamethrower = Class(TDFMachineGunWeapon) {
        },
		Suicide = Class(TMobileKamikazeBombWeapon) {   
     
			OnFire = function(self)			
				self.unit:Kill()
				TMobileKamikazeBombWeapon.OnFire(self)
			end,
        },
    },

	OnStopBeingBuilt = function(self,builder,layer)
		TLandUnit.OnStopBeingBuilt(self,builder,layer)
		ForkThread(function()
		if not self.AnimationManipulator then
            self.AnimationManipulator = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator)
        end
		self.AnimationManipulator:PlayAnim('/Mods/Mechdivers/units/UEF/CSKMDTL0207/CSKMDTL0207_Unpack.sca', false):SetRate(1)
		self.build = true
		self.Fracht = {}
        self.Rampen = {}
        self.Schieber = {}
        self.Dreher = {}
        self.Kommen = {}
        self.Reihe = {}
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition()
		self.unit = CreateUnitHPR('UEL0106', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:AddToggleCap('RULEUTC_ProductionToggle')
		self:RemoveCommandCap('RULEUCC_Transport')
		self.load = true
		self.SuicideMode = false
		self.Trash:Add(ForkThread(self.Wachen, self))
        self.Schieber[1] = CreateSlider(self, 'Platz1', 0, 0, 0, FAHRT)
        self.Trash:Add(self.Schieber[1])
        self.Dreher[1] = CreateRotator(self, 'Dreh1', 'y', 0, 300)
        self.Trash:Add(self.Dreher[1])
		self.Rampen[1] = CreateRotator(self, 'Clap', 'x', 0, 50)
        self.Trash:Add(self.Rampen[1])
		local platz = self:PlatzFuer()
		self:Aufnehmen(self.unit, platz)
		end)
    end,
	
	DeathThread = function( self, overkillRatio , instigator)  
        self:DestroyAllDamageEffects()
		local army = self:GetArmy()

		if self.PlayDestructionEffects then
            self:CreateDestructionEffects(overkillRatio)
        end

        if self.ShowUnitDestructionDebris and overkillRatio then
            self:CreateUnitDestructionDebris(true, true, overkillRatio > 2)
        end
		
	if self.load == false and self.SuicideMode == false then
	
	elseif self.load == true and self.SuicideMode == false then
	if self.Bot then
	self.Bot:Destroy()
	end
	local RandomNumber = math.random(1, 2)
	if RandomNumber == 2 then
	SetIgnoreArmyUnitCap(self:GetArmy(), true)
	local position = self:GetPosition()
	local orientation = self:GetOrientation()
	local angle = 2 * math.acos(orientation[2])
	self.unit = CreateUnitHPR('UEL0106', self:GetArmy(), position[1], position[2], position[3], 0, angle, 0)
	SetIgnoreArmyUnitCap(self:GetArmy(), false)
	end
	end
		
		if self.SuicideMode == true then
        CreateAttachedEmitter(self,0, army, '/effects/emitters/explosion_fire_sparks_02_emit.bp')
		CreateAttachedEmitter(self,0, army, '/effects/emitters/napalm_01_emit.bp')
		CreateAttachedEmitter(self,0, army, '/effects/emitters/napalm_02_emit.bp')
		CreateAttachedEmitter(self,0, army, '/effects/emitters/napalm_03_emit.bp')
		CreateDeathExplosion( self, 0, 1.0)
		explosion.CreateFlash( self, 0, 2.5, army )
		local FxDeath = EffectTemplate.TAPDSHit01
		local FxDeath2 = EffectTemplate.CMobileKamikazeBombExplosion
		for k, v in FxDeath do
            CreateEmitterAtBone(self,-2,army,v):ScaleEmitter(1)
        end  
		for k, v in FxDeath2 do
            CreateEmitterAtBone(self,-2,army,v):ScaleEmitter(1.5)
        end  
		
		local position = self:GetPosition()
		local rotation = 6.28 * Random()
        DamageArea(self, position, 6, 3, 'TreeForce', true)
        DamageArea(self, position, 6, 3, 'TreeForce', true)
        CreateDecal(position, rotation, 'scorch_010_albedo', '', 'Albedo', 11, 11, 250, 120, army)
		end
		
		self:CreateWreckage(overkillRatio or self.overkillRatio)
        self:PlayUnitSound('Destroyed')
        self:Destroy()
    end,
	
	OnScriptBitSet = function(self, bit)
        TLandUnit.OnScriptBitSet(self, bit)
		if bit == 7 then 
		self:Entladen()	
		elseif bit == 4 then
		if self.SuicideMode == true then
		self.SuicideMode = false
		KillThread(self.AutomaticDetonationThreadHandle)
		self:SetSpeedMult(1)
		elseif self.SuicideMode == false then
		self.SuicideMode = true
		self.AutomaticDetonationThreadHandle = self:ForkThread(self.AutomaticDetonationThread)
		self:SetSpeedMult(3)
		end
		self:SetScriptBit('RULEUTC_ProductionToggle', false)
		end
    end,

    OnScriptBitClear = function(self, bit)
        TLandUnit.OnScriptBitClear(self, bit)
		if bit == 7 then
		self:Entladen()
		elseif bit == 4 then
		end
    end,
	
	
Rampe = function(self, unten)
        for i, r in RAMPEN do
            self.Rampen[i]:SetGoal(unten and r[2] or 0)
        end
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
			v:SetDoNotTarget(true)
			v:SetUnSelectable(true)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v:RemoveCommandCap('RULEUCC_Attack')
			v:RemoveCommandCap('RULEUCC_RetaliateToggle')
			v:RemoveCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('Box', 0, 0,0, 0.6, 0.6, 0.6)
            v.AnimationManipulator2 = CreateAnimator(v)
            v.Trash:Add(v.AnimationManipulator2)
		v.AnimationManipulator2:PlayAnim('/Mods/Mechdivers/units/UEF/CSKMDTL0205/Bot.sca', false):SetRate(1)
        end
		self.AnimationManipulator:SetRate(-1)
		self:AddCommandCap('RULEUCC_Attack')
		self:AddCommandCap('RULEUCC_RetaliateToggle')
		self:AddCommandCap('RULEUCC_Stop')
		self:SetWeaponEnabledByLabel('Flamethrower', true)
    end,

    Ausladen = function(self)
	self:RemoveCommandCap('RULEUCC_Attack')
	self:RemoveCommandCap('RULEUCC_RetaliateToggle')
	self:RemoveCommandCap('RULEUCC_Stop')
	self:SetWeaponEnabledByLabel('Flamethrower', false)
	self.AnimationManipulator:SetRate(1)
        IssueClearCommands({ self })
        WaitSeconds(1.5)                                  -- laufende Auffahrt zu Ende kommen lassen
        self:Rampe(true)
        WaitSeconds(1)
        for i = PLAETZE, 1, -1 do
            local v = self.Fracht[i]
            if v and not v:IsDead() then
				v:ShowBone(0,true)
				v.AnimationManipulator2:Destroy()
                self:Lauf(v, true)
                self.Dreher[i]:SetSpeed(300)
                self.Dreher[i]:SetGoal(180)                           -- erst umdrehen
                WaitFor(self.Dreher[i])
                self:Schiebe(i, 0, DECK, OBEN)                        -- vorwaerts zur Rampe
                self:Schiebe(i, 0, 0.01, FUSS)                        -- Rampe runter
                self:Lauf(v, false)
                local blick = v:GetOrientation()                      -- schaut nach hinten raus
                v:DetachFrom(true)
                v.AufDeck = nil
                local p, m = self:GetPosition('Hinten'), self:GetPosition()
				v:SetDoNotTarget(false)
				v:SetUnSelectable(false)
				v.CanTakeDamage = true
				v.CanBeKilled = true
				v:AddCommandCap('RULEUCC_Attack')
				v:AddCommandCap('RULEUCC_RetaliateToggle')
				v:AddCommandCap('RULEUCC_Stop')
				v:SetCollisionShape('Box', 0, 0,0, 0.6, 0.6, 0.6)
				v:SetCollisionShape('Box', 0, 0,0, 0.6, 0.6, 0.6)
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
	
	AutomaticDetonationThread = function(self)
		while not self:IsDead() do
			local unitPos = self:GetPosition()
            #Get Enemy units in the area
			local units = self:GetAIBrain():GetUnitsAroundPoint(categories.MOBILE + categories.LAND, unitPos, 2, 'Enemy')
            for _,unit in units do
				self:GetWeaponByLabel'Suicide':FireWeapon()
				self:Kill()
            end
            
            #Wait 2 seconds
            WaitSeconds(2)
		end	
    end,
	
	OnReclaimed = function(self, reclaimer)
		 for i = PLAETZE, 1, -1 do
            local v = self.Fracht[i]
            if v and not v:IsDead() then
	v:DetachFrom(true)
			v:SetDoNotTarget(false)
			v:SetUnSelectable(false)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v.AnimationManipulator2:Destroy()
			v:AddCommandCap('RULEUCC_Attack')
			v:AddCommandCap('RULEUCC_RetaliateToggle')
			v:AddCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('Box', 0, 0,0, 0.2, 0.6, 0.2)
        end
		end
    end,
	
}

TypeClass = CSKMDTL0207