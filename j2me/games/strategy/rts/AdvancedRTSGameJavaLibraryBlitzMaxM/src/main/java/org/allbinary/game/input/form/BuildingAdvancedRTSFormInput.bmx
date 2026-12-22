' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses BuildingRTSFormInput GameNotificationEvent BasicColorFactory SmallIntegerSingletonFactory BooleanFactory Group Exception GeographicMapCompositeInterface BasicGeographicMap AllBinaryGameLayerManager DropCellPositionHistory WaypointCellPositionHistory AdvancedRTSPlayerLayerInterface AdvancedPlayerOwnedRTSLayers ErrorSound GameNotificationEventHandler RTSPlayerLayerInterface RTSLayer RTSLayerEvent NullPathFindingLayer BuildingEventHandler LocalPlayerBuildingEventHandler AllBinaryLayerManager

Type BuildingAdvancedRTSFormInput Extends BuildingRTSFormInput
    Field atLeastOneHouseGameNotificationEvent:GameNotificationEvent
    Field BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput:RTSLayerEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BuildingAdvancedRTSFormInput()
        Self.BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput = New RTSLayerEvent.jinit_RTSLayerEvent(NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER)
    End Method
    

    Method jinit_BuildingAdvancedRTSFormInput:BuildingAdvancedRTSFormInput(groupInterface:Group[], isUnitProducer:Int)
        Self.jinit_BuildingRTSFormInput(groupInterface, isUnitProducer)
        Self.jfields_BuildingAdvancedRTSFormInput()
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory_S.getInstance()
        Local jhaN83830:JInteger = SmallIntegerSingletonFactory_S.getInstance().getAt(2); Self.atLeastOneHouseGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, "Build At Least One House First", jhaN83830, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(allBinaryGameLayerManager_l)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Self.atLeastOneHouseGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    End Method
    

    Method isPositionBlocked:Int()
        If DropCellPositionHistory_S.getInstance().isCellPositionWithDrop(Self.getSelectedGeographicCellPosition()) Or WaypointCellPositionHistory_S.getInstance().isCellPositionWithDrop(Self.getSelectedGeographicCellPosition()) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isBuildAttemptValid:Int(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerInterface:RTSLayer)
        Local advancedRTSPlayerLayerInterface_l:AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(rtsPlayerLayerInterface_l)
        Local advancedPlayerOwnedRTSLayers_l:AdvancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface_l.getAdvancedPlayerOwnedRTSLayers()
        Local totalHouses:Int = advancedPlayerOwnedRTSLayers_l.getHouseList().size()
        If (totalHouses < 1) And (JR.indexOf(layerInterface.getName(), " House") < 0) Then
            rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.atLeastOneHouseGameNotificationEvent)
            End If
            Return False
        End If
        Return Super.isBuildAttemptValid(rtsPlayerLayerInterface_l, layerInterface)
    End Method
    

    Method add(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, layerInterface:RTSLayer)
        Self.BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput.setRtsLayer(layerInterface)
        BuildingEventHandler_S.getInstance().fireEvent(Self.BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput)
        If (AdvancedRTSPlayerLayerInterface(rtsPlayerLayerInterface_l)).isLocalPlayer() Then
            LocalPlayerBuildingEventHandler_S.getInstance().fireEvent(Self.BUILD_BUILDING_RTS_LAYER_EVENT_BuildingAdvancedRTSFormInput)
        End If
        Super.add(rtsPlayerLayerInterface_l, layerManager, layerInterface)
    End Method
End Type

Type BuildingAdvancedRTSFormInput_S
    Global jinst:BuildingAdvancedRTSFormInput_S

    Function jc:BuildingAdvancedRTSFormInput_S()
        If jinst = Null Then
            jinst = New BuildingAdvancedRTSFormInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

