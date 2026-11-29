' Generated Code Do Not Modify
' package org.allbinary.game.layer.resources
' juses OnDemandResourcesFactory GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory BaseResourceAnimationInterfaceFactoryInterfaceFactory ResourceLoadingLevelFactory Features MainFeatureFactory LayerPlacementInterfaceBasicArrayListFactoryInterface ImageCache Exception OnDemandResources CommonStrings PreLogUtil StringMaker

Type OnDemandLoader Extends JObject
    Field onDemandResourcesFactory_OnDemandLoader_t:OnDemandResourcesFactory
    Field gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_OnDemandLoader_t:GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory
    Field resourceAnimationInterfaceFactoryInterfaceFactory_OnDemandLoader:BaseResourceAnimationInterfaceFactoryInterfaceFactory
    

    Method jinit_OnDemandLoader:OnDemandLoader(onDemandResourcesFactory_l:OnDemandResourcesFactory, gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_l:GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, resourceAnimationInterfaceFactoryInterfaceFactory:BaseResourceAnimationInterfaceFactoryInterfaceFactory)
        Self.onDemandResourcesFactory_OnDemandLoader_t = onDemandResourcesFactory_l
        Self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_OnDemandLoader_t = gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_l
        Self.resourceAnimationInterfaceFactoryInterfaceFactory_OnDemandLoader = resourceAnimationInterfaceFactoryInterfaceFactory
        Return Self
    End Method
    

    Method init(imageCache_l:ImageCache, level:Int, loadingString:String)
        Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
        If Features_S.getInstance().isFeature(MainFeatureFactory_S.getInstance().LOAD_ALL) Then
            If Self.resourceAnimationInterfaceFactoryInterfaceFactory_OnDemandLoader.isInitialized() Then
                Return
            End If
            Self.initAll(imageCache_l, loadingString)
        ElseIf level <> resourceLoadingLevelFactory_l.LOAD_ALL.getLevel() Then
            Local layerPlacementInterfaceBasicArrayListFactoryInterface_l:LayerPlacementInterfaceBasicArrayListFactoryInterface = Self.gameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory_OnDemandLoader_t.getInstance(level)
            Self.initLevel(layerPlacementInterfaceBasicArrayListFactoryInterface_l, imageCache_l, level, loadingString)
        End If
    End Method
    

    Method initAll(imageCache_l:ImageCache, loadingString:String)
        Local index:Int = 0
        Local portion:Int = 120
        Local onDemandResources_l:OnDemandResources
        If 1 Then
            Local onDemandIndex:Int = Self.onDemandResourcesFactory_OnDemandLoader_t.size()
            #jl1
            While JR.preAddI(onDemandIndex, -1) >= 0
            onDemandResources_l = Self.onDemandResourcesFactory_OnDemandLoader_t.remove(onDemandIndex)
            If onDemandResources_l <> OnDemandResources_S.jc().NULL_ON_DEMAND_RESOURCES Then
                index = onDemandResources_l.initAt(imageCache_l, Self.resourceAnimationInterfaceFactoryInterfaceFactory_OnDemandLoader, portion, loadingString, index)
            End If
            Wend
        End If
    End Method
    

    Method initLevel(layerPlacementInterfaceBasicArrayListFactoryInterface_l:LayerPlacementInterfaceBasicArrayListFactoryInterface, imageCache_l:ImageCache, level:Int, loadingString:String)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local portion:Int = 120
        Local index:Int = 0
        Local onDemandArray:Int[] = layerPlacementInterfaceBasicArrayListFactoryInterface_l.getOnDemandResources()
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(commonStrings_l.START).appendint(onDemandArray.Length).toString(), Self, "initLevel")
        Local onDemandResources_l:OnDemandResources
        If 1 Then
            Local onDemandIndex:Int = onDemandArray.Length
            #jl2
            While JR.preAddI(onDemandIndex, -1) >= 0
            onDemandResources_l = Self.onDemandResourcesFactory_OnDemandLoader_t.remove(onDemandArray[onDemandIndex])
            If onDemandResources_l <> OnDemandResources_S.jc().NULL_ON_DEMAND_RESOURCES Then
                index = onDemandResources_l.initAt(imageCache_l, Self.resourceAnimationInterfaceFactoryInterfaceFactory_OnDemandLoader, portion, loadingString, index)
            End If
            Wend
        End If
    End Method
End Type

Type OnDemandLoader_S
    Global jinst:OnDemandLoader_S

    Function jc:OnDemandLoader_S()
        If jinst = Null Then
            jinst = New OnDemandLoader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

