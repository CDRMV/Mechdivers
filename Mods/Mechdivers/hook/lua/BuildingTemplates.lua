do
    local inserts = {
	    {
            'T1MDGroundDefense',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD0100','UABMD0201','URBMD0105',false},
        },
		{
            'T1MDGroundDefense2',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD0100','UABMD0202','URBMD0105',false},
        },
		{
            'T2MDDetectorTower',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0100',false},
        },
		{
            'T2MDTacticalJammer',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,'UABMD0203','URBMD0101',false},
        },
		{
            'T2MDRadarJammer',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD00205',false,'URBMD0205',false},
        },
		{
            'T2MDMonolith',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,'UABMD0204','URBMD0204',false},
        },
		{
            'T2MDOvershipComArray',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,'UABMD0205',false,false},
        },
		{
            'T2MDDronestation',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0102',false},
        },
		{
            'T2MDGroundDefense',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0106',false},
        },
		{
            'T3MDGroundDefense',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0300',false},
        },
		{
            'T3MDGroundDefense2',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0301',false},
        },
		{
            'T3MDGroundDefense3',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0201',false},
        },
		{
            'T3MDGroundDefense4',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0202',false},
        },
		{
            'T3MDAADefense',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0302',false},
        },
		{
            'T3MDSlatterSAM',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD00300',false,false,false},
        },
		{
            'T3MDMortar',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0303',false},
        },
		{
            'T3MDDeimos',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD00301',false,false,false},
        },
		{
            'T3MDDeimosStorage',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD00302',false,false,false},
        },
		{
            'T3MDAntiOrbitalCannon',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD00303','UABMD0303','URBMD0304',false},
        },
		{
            'MDExWeatherManipulator',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,'UABMD0400',false,false},
        },
		{
            'MDExMissileLauncher',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD00400',false,false,false},
        },
        {
            'T1AdvancedLightBotFactory',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,'UABMD0100','URBMD0103',false},
        },
		{
            'VehicleFactory',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD00101',false,false,false},
        },
		{
            'EagleFactory',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD00202',false,false,false},
        },
		{
            'T2AdvancedHeavyFactory',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,'UABMD0200','URBMD0104',false},
        },
		{
            'T2AdvancedHeavyFactory2',
            --UEF       AEON      CYBRAN    SERAPHIM
            {false,false,'URBMD0203',false},
        },
		{
            'Landingpad',
            --UEF       AEON      CYBRAN    SERAPHIM
            {'UEBMD00100','UABMD0102','URBMD00100',false},
        },
    }
    for group, data in inserts do
        for i, id in data[2] do
            if BuildingTemplates[i] and id then-- and __blueprints[id] then
                table.insert(BuildingTemplates[i], {data[1], id})
            end
        end
    end
end
