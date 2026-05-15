local zoneNames = {
    'AIRP', 'ALAMO', 'ALTA', 'ARMYB', 'BANHAMC', 
    'BANNING', 'BAYTRE', 'BEACH', 'BHAMCA', 'BRADP', 
    'BRADT', 'BURTON', 'CALAFB', 'CANNY', 'CCREAK', 
    'CHAMH', 'CHIL', 'CHU', 'CMSW', 'CYPRE', 'DAVIS', 
    'DELBE', 'DELPE', 'DELSOL', 'DESRT', 'DOWNT', 'DTVINE', 
    'EAST_V', 'EBURO', 'ELPH', 'ELYSIAN', 'GALPC', 'GOLF', 
    'GRAPES', 'GREATN', 'HARMO', 'HAWICK', 'HORS', 'HUAM', 
    'HUMAN', 'ISLP', 'JLTRA', 'KOREAT', 'LACT', 'LAGO', 'LDAM', 
    'LEGS', 'LMESA', 'LOSPUER', 'MIRR', 'MISSION', 'MORI', 
    'MOTEL', 'MTCHIL', 'MTGORDO', 'MTJOSE', 'MURRI', 'NCHU', 
    'NOOSE', 'OCEANA', 'PALCOV', 'PALETO', 'PALFOR', 'PALHIGH', 
    'PALMPOW', 'PBLUFF', 'PBOX', 'RANCHO', 'RGLEN', 'RICHM', 
    'ROCKF', 'RTRAK', 'SANAND', 'SANCHIA', 'SANDY', 'SKID', 
    'SLAV', 'STAD', 'STRAW', 'TATAMO', 'TERMINA', 'TEXTI', 
    'TONGVAG', 'TONGVAH', 'VCANA', 'VESP', 'VINE', 'WINDF', 
    'WVINE', 'ZANCUDO', 'ZP_ORT', 'ZQ_UAR', 'PROL', 'COSTAN', 
    'NORTHV', 'SCUBA', 'PALMERE', 'SANPED', 'REEDS', 'SANCH', 
    'BHAMCA', 'CMSW', 'GALLI', 'GOLF', 'MTJOSE', 'SLAB', 'TATAV', 
    'VMTN', 'WINDF', 'OBSERV', '     MOVIE', 'MORN', 'TEXTI', 'JAIL', 
    'GRTC', 'GCHASE', 'GCHAP', 'GRTCHA', 'GREATC', 
    'TONGV', 'TONGVA', 'TONGVAV', 'TONGVAL'
}

CreateThread(function()
    while true do
        Wait(0)
        if IsPauseMenuActive() then
            HideHudComponentThisFrame(10)
            HideHudComponentThisFrame(13) -- Map Scale backup
        end
        
        DisplayHelpTextThisFrame(false)
    end
end)

CreateThread(function()
    -- Blank out the Menu Label (The parent for map text)
    AddTextEntry('FE_HLP10', "") 
    
    -- Blank out all 1321+ individual zone possibilities
    for i = 1, #zoneNames do
        AddTextEntry(zoneNames[i], "")
    end
end)