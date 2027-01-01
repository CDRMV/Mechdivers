#****************************************************************************
#**
#**  File     :  /units/UEL0303b/UEL0303b_script.lua
#**  Author(s):  CDRMV
#**
#**  Summary  :  UEF Patroit/Emancipator Mech Script
#**
#**  Copyright © 2025, Commander Survival Kit Project
#****************************************************************************

local TerranWeaponFile = import('/lua/terranweapons.lua')
local TWalkingLandUnit = import('/lua/defaultunits.lua').WalkingLandUnit
local TSAMLauncher = import('/lua/terranweapons.lua').TSAMLauncher
local TDFGaussCannonWeapon = import('/lua/terranweapons.lua').TDFGaussCannonWeapon
local TDFMachineGunWeapon = import('/lua/terranweapons.lua').TDFMachineGunWeapon
local DummyTurretWeapon = import('/mods/Mechdivers/lua/CSKMDWeapons.lua').DummyTurretWeapon
local EffectUtils = import('/lua/effectutilities.lua')
local Effects = import('/lua/effecttemplates.lua')
local explosion = import('/lua/defaultexplosions.lua')
local CreateDeathExplosion = explosion.CreateDefaultHitExplosionAtBone
local RAMPEN = { { 'Door2', -107 } }          -- eine Heckrampe; Winkel passt zum Modell
local FUSS = -1.30      -- Fuss der offenen Rampe (nach hinten ist negativ)
local OBEN = -0.80      -- Oberkante der Rampe = Heckoeffnung
local REICHWEITE = 9
-- Stellplaetze in Spielkoordinaten (x quer, z nach vorn); Schieber fahren den Platz-Knochen die Rampe entlang
local PLATZ = { { 0, 0 }, }
local PLAETZE = table.getn(PLATZ)
local FRACHT_ID = 'uel0106'       -- nur Mech Marines
local DECK = 0.145
local FAHRT = 1.5

CSKMDTL0303b = Class(TWalkingLandUnit) {

    Weapons = {
        L_MissileLauncher = Class(TSAMLauncher) {},
		R_MissileLauncher = Class(TSAMLauncher) {},
		Dummy = Class(DummyTurretWeapon) {},
		R_Cannon = Class(TDFGaussCannonWeapon) {

		PlayFxMuzzleSequence = function(self, muzzle)
		TDFGaussCannonWeapon.PlayFxMuzzleSequence(self, muzzle)
		if muzzle == 'R_Cannon_Muzzle01' then
		CreateAttachedEmitter(self.unit, 'R_Cannon_Shell01', self.unit:GetArmy(), '/mods/Mechdivers/effects/emitters/autocannon_shell_01_emit.bp')
		end
		if muzzle == 'R_Cannon_Muzzle02' then
		CreateAttachedEmitter(self.unit, 'R_Cannon_Shell02', self.unit:GetArmy(), '/mods/Mechdivers/effects/emitters/autocannon_shell_01_emit.bp')
		end
		end,
		},
		L_Cannon = Class(TDFGaussCannonWeapon) {
		PlayFxMuzzleSequence = function(self, muzzle)
		TDFGaussCannonWeapon.PlayFxMuzzleSequence(self, muzzle)
		if muzzle == 'L_Cannon_Muzzle01' then
		CreateAttachedEmitter(self.unit, 'L_Cannon_Shell01', self.unit:GetArmy(), '/mods/Mechdivers/effects/emitters/autocannon_shell_01_emit.bp')
		end
		if muzzle == 'L_Cannon_Muzzle02' then
		CreateAttachedEmitter(self.unit, 'L_Cannon_Shell02', self.unit:GetArmy(), '/mods/Mechdivers/effects/emitters/autocannon_shell_01_emit.bp')
		end
		end,
		},
		R_GatlingCannon = Class(TDFMachineGunWeapon) 
        {
            PlayFxWeaponPackSequence = function(self)
                if self.SpinManip then
                    self.SpinManip:SetTargetSpeed(0)
                end
                self.ExhaustEffects = EffectUtils.CreateBoneEffects( self.unit, 'R_Gatling_Muzzle', self.unit:GetArmy(), Effects.WeaponSteam01 )
                TDFMachineGunWeapon.PlayFxWeaponPackSequence(self)
            end,
        
            PlayFxRackSalvoChargeSequence = function(self)
                if not self.SpinManip then 
                    self.SpinManip = CreateRotator(self.unit, 'R_Gatling_Rotate', 'z', nil, 270, 180, 60)
                    self.unit.Trash:Add(self.SpinManip)
                end
                
                if self.SpinManip then
                    self.SpinManip:SetTargetSpeed(500)
                end
                TDFMachineGunWeapon.PlayFxRackSalvoChargeSequence(self)
            end,            
            
            PlayFxRackSalvoReloadSequence = function(self)
                if self.SpinManip then
                    self.SpinManip:SetTargetSpeed(200)
                end
                self.ExhaustEffects = EffectUtils.CreateBoneEffects( self.unit, 'R_Gatling_Muzzle', self.unit:GetArmy(), Effects.WeaponSteam01 )
                TDFMachineGunWeapon.PlayFxRackSalvoChargeSequence(self)
            end,
        },
		L_GatlingCannon = Class(TDFMachineGunWeapon) 
        {
            PlayFxWeaponPackSequence = function(self)
                if self.SpinManip then
                    self.SpinManip:SetTargetSpeed(0)
                end
                self.ExhaustEffects = EffectUtils.CreateBoneEffects( self.unit, 'L_Gatling_Muzzle', self.unit:GetArmy(), Effects.WeaponSteam01 )
                TDFMachineGunWeapon.PlayFxWeaponPackSequence(self)
            end,
        
            PlayFxRackSalvoChargeSequence = function(self)
                if not self.SpinManip then 
                    self.SpinManip = CreateRotator(self.unit, 'L_Gatling_Rotate', 'z', nil, 270, 180, 60)
                    self.unit.Trash:Add(self.SpinManip)
                end
                
                if self.SpinManip then
                    self.SpinManip:SetTargetSpeed(500)
                end
                TDFMachineGunWeapon.PlayFxRackSalvoChargeSequence(self)
            end,            
            
            PlayFxRackSalvoReloadSequence = function(self)
                if self.SpinManip then
                    self.SpinManip:SetTargetSpeed(200)
                end
                self.ExhaustEffects = EffectUtils.CreateBoneEffects( self.unit, 'L_Gatling_Muzzle', self.unit:GetArmy(), Effects.WeaponSteam01 )
                TDFMachineGunWeapon.PlayFxRackSalvoChargeSequence(self)
            end,
        },
		GatlingCannon = Class(TDFMachineGunWeapon) 
        {
            PlayFxWeaponPackSequence = function(self)
                if self.SpinManip then
                    self.SpinManip:SetTargetSpeed(0)
                end
                self.ExhaustEffects = EffectUtils.CreateBoneEffects( self.unit, 'Gatling_Turret_Muzzle', self.unit:GetArmy(), Effects.WeaponSteam01 )
                TDFMachineGunWeapon.PlayFxWeaponPackSequence(self)
            end,
        
            PlayFxRackSalvoChargeSequence = function(self)
                if not self.SpinManip then 
                    self.SpinManip = CreateRotator(self.unit, 'Gatling_Turret_Rotate', 'z', nil, 270, 180, 60)
                    self.unit.Trash:Add(self.SpinManip)
                end
                
                if self.SpinManip then
                    self.SpinManip:SetTargetSpeed(500)
                end
                TDFMachineGunWeapon.PlayFxRackSalvoChargeSequence(self)
            end,            
            
            PlayFxRackSalvoReloadSequence = function(self)
                if self.SpinManip then
                    self.SpinManip:SetTargetSpeed(200)
                end
                self.ExhaustEffects = EffectUtils.CreateBoneEffects( self.unit, 'Gatling_Turret_Muzzle', self.unit:GetArmy(), Effects.WeaponSteam01 )
                TDFMachineGunWeapon.PlayFxRackSalvoChargeSequence(self)
            end,
        },
    },  

	OnCreate = function(self)
        TWalkingLandUnit.OnCreate(self)
		ForkThread( function()
		self:HideBone( 'L_MissileLauncher', true )
		self:HideBone( 'R_MissileLauncher', true )
		self:HideBone( 'L_Gatling_Arm', true )
		self:HideBone( 'R_Gatling_Arm', true )
		self:HideBone( 'L_Cannon_Arm', true )
		self:HideBone( 'R_Cannon_Arm', true )
		self:HideBone( 'L_LaserCannon', true )
		self:HideBone( 'R_LaserCannon', true )
		self:HideBone( 'Autocannon_Turret', true )
		Dummy = self:GetWeaponByLabel('Dummy')
		self.R_Cannon = self:GetWeaponByLabel('R_Cannon')
		self.L_Cannon = self:GetWeaponByLabel('L_Cannon')
		self.L_GatlingCannon = self:GetWeaponByLabel('L_GatlingCannon')
		self.R_GatlingCannon = self:GetWeaponByLabel('R_GatlingCannon')
		self.L_MissileLauncher = self:GetWeaponByLabel('L_MissileLauncher')
		self.R_MissileLauncher = self:GetWeaponByLabel('R_MissileLauncher')

		self.RandomNumber = 1
		
		if self.RandomNumber == 1 then
		self:HideBone( 'L_MissileLauncher', true )
		self:HideBone( 'R_MissileLauncher', true )
		self:HideBone( 'L_Gatling_Arm', true )
		self:HideBone( 'R_Gatling_Arm', true )
		self:ShowBone( 'L_Cannon_Arm', true )
		self:ShowBone( 'R_Cannon_Arm', true )
		Dummy:SetEnabled(true)
		self:CreateEnhancement('RightAutoCannon')
		self:CreateEnhancement('LeftAutoCannon')
		elseif self.RandomNumber == 2 then
		self:ShowBone( 'L_MissileLauncher', true )
		self:HideBone( 'R_MissileLauncher', true )
		self:HideBone( 'L_Gatling_Arm', true )
		self:ShowBone( 'R_Gatling_Arm', true )
		self:HideBone( 'L_Cannon_Arm', true )
		self:HideBone( 'R_Cannon_Arm', true )
		Dummy:SetEnabled(true)
		self:CreateEnhancement('RightGatling')
		self:CreateEnhancement('LeftMissileLauncher')
		end
		end
		)
    end,
	
	OnStopBeingBuilt = function(self,builder,layer)
        TWalkingLandUnit.OnStopBeingBuilt(self,builder,layer)
		self.build = true
		self.Fracht = {}
        self.Rampen = {}
        self.Schieber = {}
        self.Dreher = {}
        self.Kommen = {}
        self.Reihe = {}
		self:HideBone( 'L_MissileLauncher', true )
		self:HideBone( 'R_MissileLauncher', true )
		self:HideBone( 'L_Gatling_Arm', true )
		self:HideBone( 'R_Gatling_Arm', true )
		self:HideBone( 'L_Cannon_Arm', true )
		self:HideBone( 'R_Cannon_Arm', true )
		self:HideBone( 'L_LaserCannon', true )
		self:HideBone( 'R_LaserCannon', true )
		self:HideBone( 'Autocannon_Turret', true )
		if self.RandomNumber == 1 then
		self:HideBone( 'L_MissileLauncher', true )
		self:HideBone( 'R_MissileLauncher', true )
		self:HideBone( 'L_Gatling_Arm', true )
		self:HideBone( 'R_Gatling_Arm', true )
		self:ShowBone( 'L_Cannon_Arm', true )
		self:ShowBone( 'R_Cannon_Arm', true )
		Dummy:SetEnabled(true)
		self:CreateEnhancement('RightAutoCannon')
		self:CreateEnhancement('LeftAutoCannon')
		elseif self.RandomNumber == 2 then
		self:ShowBone( 'L_MissileLauncher', true )
		self:HideBone( 'R_MissileLauncher', true )
		self:HideBone( 'L_Gatling_Arm', true )
		self:ShowBone( 'R_Gatling_Arm', true )
		self:HideBone( 'L_Cannon_Arm', true )
		self:HideBone( 'R_Cannon_Arm', true )
		Dummy:SetEnabled(true)
		self:CreateEnhancement('RightGatling')
		self:CreateEnhancement('LeftMissileLauncher')
		end
		SetIgnoreArmyUnitCap(self:GetArmy(), true)
		local position = self:GetPosition()
		self.unit = CreateUnitHPR('UEL0106', self:GetArmy(), position[1], position[2], position[3], 0, 0, 0)
		self.unit:HideBone(0, true)
		--self.unit:HideRifle()
		SetIgnoreArmyUnitCap(self:GetArmy(), false)
		self:RemoveCommandCap('RULEUCC_Transport')
		if not self.AnimationManipulator then
            self.AnimationManipulator = CreateAnimator(self)
            self.Trash:Add(self.AnimationManipulator)
        end
		self.AnimationManipulator:PlayAnim('/Mods/Mechdivers/units/UEF/CSKMDTL0303/CSKMDTL0303_Afold01.sca', false):SetRate(0)
		self.load = true
		self.fold = false
		self.Trash:Add(ForkThread(self.Wachen, self))
        self.Schieber[1] = CreateSlider(self, 'Bot', 0, 0, 0, FAHRT)
        self.Trash:Add(self.Schieber[1])
        self.Dreher[1] = CreateRotator(self, 'Bot', 'y', 0, 300)
        self.Trash:Add(self.Dreher[1])
		self.Rampen[1] = CreateRotator(self, 'Rampe', 'x', 0, -110)
        self.Trash:Add(self.Rampen[1])
		local platz = self:PlatzFuer()
		self:Aufnehmen(self.unit, platz)
    end,
	
	CreateEnhancement = function(self, enh)
        TWalkingLandUnit.CreateEnhancement(self, enh)
        local bp = self:GetBlueprint().Enhancements[enh]
        if not bp then return end
        if enh == 'LeftGatling' then
		self.L_Cannon:SetEnabled(false)
		self.L_GatlingCannon:SetEnabled(true)
		self.L_MissileLauncher:SetEnabled(false)
		
        elseif enh == 'RightGatling' then
		self.R_Cannon:SetEnabled(false)
		self.R_GatlingCannon:SetEnabled(true)
		self.R_MissileLauncher:SetEnabled(false)
		
		elseif enh == 'RightAutoCannon' then
		self.R_Cannon:SetEnabled(true)
		self.R_GatlingCannon:SetEnabled(false)
		self.R_MissileLauncher:SetEnabled(false)
		
		elseif enh == 'LeftAutoCannon' then
		self.L_Cannon:SetEnabled(true)
		self.L_GatlingCannon:SetEnabled(false)
		self.L_MissileLauncher:SetEnabled(false)
		
		elseif enh == 'LeftMissileLauncher' then
		self.L_Cannon:SetEnabled(false)
		self.L_GatlingCannon:SetEnabled(false)
		self.L_MissileLauncher:SetEnabled(true)
		
		elseif enh == 'RightMissileLauncher' then
		self.R_Cannon:SetEnabled(false)
		self.R_GatlingCannon:SetEnabled(false)
		self.R_MissileLauncher:SetEnabled(true)
        end
    end,
	
	DeathThread = function( self, overkillRatio , instigator)  
		local army = self:GetArmy()
		CreateAttachedEmitter(self, 'L_Gatling_Arm', army, '/effects/emitters/destruction_explosion_concussion_ring_03_emit.bp')
        CreateAttachedEmitter(self,'L_Gatling_Arm', army, '/effects/emitters/explosion_fire_sparks_02_emit.bp')
		CreateDeathExplosion( self, 'L_Gatling_Arm', 1.0)
		explosion.CreateFlash( self, 'L_Gatling_Arm', 1.0, army )
		self:HideBone("L_Cannon_Arm", true)
		self:HideBone("L_Gatling_Arm", true)
		self:HideBone("L_MissileLauncher", true)
		CreateAttachedEmitter(self, 'R_Gatling_Arm', army, '/effects/emitters/destruction_explosion_concussion_ring_03_emit.bp')
        CreateAttachedEmitter(self,'R_Gatling_Arm', army, '/effects/emitters/explosion_fire_sparks_02_emit.bp')
		CreateDeathExplosion( self, 'R_Gatling_Arm', 1.0)
		explosion.CreateFlash( self, 'R_Gatling_Arm', 1.0, army )
		self:HideBone("R_Cannon_Arm", true)
		self:HideBone("R_Gatling_Arm", true)
		self:HideBone("R_MissileLauncher", true)

        if self.DeathAnimManip then
            WaitFor(self.DeathAnimManip)
        end

    
        self:DestroyAllDamageEffects()
        self:CreateWreckage( overkillRatio )
		
		if self.PlayDestructionEffects then
            self:CreateDestructionEffects(overkillRatio)
        end

        if self.ShowUnitDestructionDebris and overkillRatio then
            self:CreateUnitDestructionDebris(true, true, overkillRatio > 2)
        end
		
        self:PlayUnitSound('Destroyed')
        self:Destroy()
    end,
	
	OnScriptBitSet = function(self, bit)
        TWalkingLandUnit.OnScriptBitSet(self, bit)
		ForkThread(function()
		if bit == 1 then 
self:Entladen()
		self.fold = true
		elseif bit == 7 then
		self:Entladen()
        end	
		end)
    end,

    OnScriptBitClear = function(self, bit)
        TWalkingLandUnit.OnScriptBitClear(self, bit)
		ForkThread(function()
		if bit == 1 then 
self:Entladen()
		self.fold = false
		elseif bit == 7 then
		self:Entladen()
		end
		end)
    end,
	
    Rampe = function(self, unten)
        for i, r in RAMPEN do
            self.Rampen[i]:SetGoal(unten and r[2] or 0)
        end
    end,

    -- Einladen: Fahrzeug auswaehlen und den Transporter anklicken (Befehl "Bewachen"). Knopf: ausladen.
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
                    if ruhe == 8 then  end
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
	self.AnimationManipulator:SetRate(1)
        local x, z = PLATZ[platz][1], PLATZ[platz][2]
        --self:Schiebe(platz, x, 0.01, FUSS, 100)        -- Knochen an den Fuss der Rampe
        if self:Passt(v) and not self.Entlaedt then
            IssueClearCommands({ v })
            v.AufDeck = true
            v:AttachBoneTo(-2, self, 'Bot')
		v:SetDoNotTarget(true)
		v.CanTakeDamage = false
		v.CanBeKilled = false
		v:SetWeaponEnabledByLabel('ArmCannonTurret', false)
		v:RemoveCommandCap('RULEUCC_Attack')
		v:RemoveCommandCap('RULEUCC_RetaliateToggle')
		v:RemoveCommandCap('RULEUCC_Stop')
		v:SetCollisionShape('Box', 0, 0, 0, 0, 0 ,0)
		v:HideBone(0, true)
		v:SetUnSelectable(true)
            self.Fracht[platz] = v
            self:Lauf(v, true)
           -- self:Schiebe(platz, x, DECK, OBEN)         -- Rampe hoch
           -- self:Schiebe(platz, x, DECK, z)
            self:Lauf(v, false)
			self.AnimationManipulator:SetRate(-1)
		self:AddCommandCap('RULEUCC_Move')
		self:AddCommandCap('RULEUCC_Attack')
		self:AddCommandCap('RULEUCC_Patrol')
		self:AddCommandCap('RULEUCC_Stop')
		self:AddCommandCap('RULEUCC_Guard')
		self:SetFireState(0)
		self:AddCommandCap('RULEUCC_RetaliateToggle')
		self:AddCommandCap('RULEUCC_Guard')
		self:SetImmobile(false)
        end
    end,

    Ausladen = function(self)
	self:RemoveCommandCap('RULEUCC_Move')
	self:RemoveCommandCap('RULEUCC_Attack')
	self:RemoveCommandCap('RULEUCC_Patrol')
	self:RemoveCommandCap('RULEUCC_Stop')
	self:SetFireState(1)
	self:RemoveCommandCap('RULEUCC_RetaliateToggle')
	self:RemoveCommandCap('RULEUCC_Guard')
	self:SetImmobile(true)
	self.AnimationManipulator:SetRate(1)
        IssueClearCommands({ self })
        WaitSeconds(1.5)                                  -- laufende Auffahrt zu Ende kommen lassen
        --self:Rampe(true)
        WaitSeconds(1)
        for i = PLAETZE, 1, -1 do
            local v = self.Fracht[i]
            if v and not v:IsDead() then
                self:Lauf(v, true)
                self.Dreher[i]:SetSpeed(300)
                self.Dreher[i]:SetGoal(180)                           -- erst umdrehen
                WaitFor(self.Dreher[i])
                self:Schiebe(i, 0, DECK, OBEN)                        -- vorwaerts zur Rampe
                self:Schiebe(i, 0, 0.01, FUSS)                        -- Rampe runter
                self:Lauf(v, false)
                local blick = v:GetOrientation()  
				-- schaut nach hinten raus
                v:DetachFrom(true)
                v.AufDeck = nil
                local p, m = self:GetPosition('Hinten'), self:GetPosition()
                Warp(v, p, blick)
							v:SetDoNotTarget(false)
			v:SetUnSelectable(false)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v:SetWeaponEnabledByLabel('ArmCannonTurret', true)
			v:AddCommandCap('RULEUCC_Attack')
			v:AddCommandCap('RULEUCC_RetaliateToggle')
			v:AddCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('Box', 0, 0,0, 0.6, 0.6, 0.6)
			v:ShowBone(0, true)
                IssueClearCommands({ v })
                IssueMove({ v }, { p[1] + (p[1] - m[1]) * (0.4 + (PLAETZE - i + 1) * 0.4), p[2], p[3] + (p[3] - m[3]) * (0.4 + (PLAETZE - i + 1) * 0.4) })
                WaitSeconds(0.6)
            end
            self:Schiebe(i, PLATZ[i][1], DECK, PLATZ[i][2], 100)
            self.Dreher[i]:SetSpeed(10000)
            self.Dreher[i]:SetGoal(0)
            self.Fracht[i] = nil
        end
        WaitSeconds(1)
        --self:Rampe(false)
        self.Entlaedt = nil
    end,

   OnKilled = function(self, instigator, type, overkillRatio)
	ForkThread(function()
        for i = PLAETZE, 1, -1 do
            local v = self.Fracht[i]
            if v and not v:IsDead() then
                v:AttachBoneTo(-2, self, 'Bot')
            end
        end
				 self.Trash:Add(ForkThread(self.Ausladen, self))
			WaitSeconds(5)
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
	
		OnReclaimed = function(self, reclaimer)
		 for i = PLAETZE, 1, -1 do
            local v = self.Fracht[i]
            if v and not v:IsDead() then
	v:DetachFrom(true)
			v:SetDoNotTarget(false)
			v:SetUnSelectable(false)
			v.CanTakeDamage = true
			v.CanBeKilled = true
			v:ShowBone(0, true)
			v:AddCommandCap('RULEUCC_Attack')
			v:AddCommandCap('RULEUCC_RetaliateToggle')
			v:AddCommandCap('RULEUCC_Stop')
			v:SetCollisionShape('Box', 0, 0,0, 0.2, 0.6, 0.2)
        end
		end
    end,
}
TypeClass = CSKMDTL0303b