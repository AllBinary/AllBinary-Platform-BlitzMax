' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses RTSFormInput SmallIntegerSingletonFactory JInteger GameNotificationEvent BasicColorFactory RTSGameStrings BooleanFactory WorkWaypoint Group GeographicMapCompositeInterface BasicGeographicMap AllBinaryGameLayerManager Exception RTSLayer GeographicMapCellPositionAreaBase GeographicMapCellPosition ABLayer AdvancedRTSPlayerLayerInterface CollidableDestroyableDamageableLayer GPoint RTSPlayerLayerInterface AllBinaryLayerManager ABCustomItem Capital StringMaker ErrorSound GameNotificationEventHandler BuildingSound AssignWaypointsUtil UnitLayer AdvancedRTSGameLayer PlayersSingletonFactory AdvancedPlayerOwnedRTSLayers

Type UnitRTSFormInput Extends RTSFormInput
    Field noMoneyGameNotificationEvent:GameNotificationEvent
    Field newUnitGameNotificationEvent:GameNotificationEvent
    

    Method jinit_UnitRTSFormInput:UnitRTSFormInput(groupInterface:Group[])
        Self.jinit_RTSFormInput(groupInterface)
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory_S.getInstance()
        Local jhaN86915:String = RTSGameStrings_S.getInstance().NO_MONEY; Local jhaN86939:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.noMoneyGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN86915, jhaN86939, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN87040:String = RTSGameStrings_S.getInstance().NEW_UNIT; Local jhaN87064:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.newUnitGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN87040, jhaN87064, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Self.getHashtable().put(WorkWaypoint_S.jc().ID, smallIntegerSingletonFactory_l.getAt(50))
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(allBinaryGameLayerManager_l)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Self.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.newUnitGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    End Method
    

    Method processGameSpecific(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, item:ABCustomItem, itemIndex:Int)
        Super.process(layerManager)
        Local associatedRtsLayer2:RTSLayer = jcast_UnitRTSFormInput_rtslayer(associatedRtsLayer)
        Local geographicMapCellPositionArea:GeographicMapCellPositionAreaBase = associatedRtsLayer2.geographicMapCellPositionAreaBase_t
        Local geographicMapCellPosition_l:GeographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition()
        Self.getHashtable().put(ABLayer_S.jc().ID, associatedRtsLayer)
        Self.getHashtable().put(UnitRTSFormInput_S.jc().DECAL_ID, (AdvancedRTSPlayerLayerInterface(rtsPlayerLayerInterface_l)).getDecalBasicColor())
        If Self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer_S.getNullInstance() Then
            Self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = Self.getInstance(layerManager, item, geographicMapCellPosition_l)
        Else
            Local selectedCellPoint:GPoint = geographicMapCellPosition_l.getPoint()
            Local positionedLayer:RTSLayer = jcast_UnitRTSFormInput_rtslayer(Self.newUnconstructedRTSLayerInterfaceArray[itemIndex])
            Local jhaN88042:Int = selectedCellPoint.getX(); Local jhaN88058:Int = selectedCellPoint.getY(); positionedLayer.setPosition(jhaN88042, jhaN88058, positionedLayer.getZP())
            Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(positionedLayer.allBinaryGameLayerManagerP)
            Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
            positionedLayer.geographicMapCellPositionAreaBase_t.update(geographicMapInterface)
        End If
        Local cellPoint:GPoint = geographicMapCellPosition_l.getMidPoint()
        Local rtsLayer_l:RTSLayer = jcast_UnitRTSFormInput_rtslayer(Self.newUnconstructedRTSLayerInterfaceArray[itemIndex])
        Local jhaN88475:Int = cellPoint.getX() - rtsLayer_l.getHalfWidth(); Local jhaN88512:Int = cellPoint.getY() - rtsLayer_l.getHalfHeight(); rtsLayer_l.setPosition(jhaN88475, jhaN88512, rtsLayer_l.getZP())
        Self.attemptBuild(associatedRtsLayer2, rtsPlayerLayerInterface_l, layerManager, jcast_UnitRTSFormInput_rtslayer(rtsLayer_l), itemIndex)
    End Method
    

    Method attemptBuild(associatedRtsLayer:RTSLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, layerInterface:RTSLayer, itemIndex:Int)
        Local cost:Int = layerInterface.getCost()
        Local capital_l:Capital = rtsPlayerLayerInterface_l.getCapital()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Trying to Build: ")
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" for: $")
        stringBuffer.appendint(cost)
        stringBuffer.append(" with ")
        stringBuffer.appendint(capital_l.getTotalMoney())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "attemptBuild")
        If cost <= capital_l.getTotalMoney() Then
            layerInterface.construct(rtsPlayerLayerInterface_l)
            Self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer_S.getNullInstance()
            rtsPlayerLayerInterface_l.add(BuildingSound_S.getInstance())
            capital_l.removeMoney(cost)
            AssignWaypointsUtil_S.getInstance().set(UnitLayer(layerInterface), AdvancedRTSGameLayer(associatedRtsLayer))
            layerManager.appendAt(layerInterface, PlayersSingletonFactory_S.jc().total)
            Local advancedRTSPlayerLayerInterface_l:AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(rtsPlayerLayerInterface_l)
            Local advancedPlayerOwnedRTSLayers_l:AdvancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface_l.getAdvancedPlayerOwnedRTSLayers()
            advancedPlayerOwnedRTSLayers_l.addUnit(layerInterface)
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.newUnitGameNotificationEvent)
            End If
        Else
            rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.noMoneyGameNotificationEvent)
            End If
        End If
    End Method
End Type

Type UnitRTSFormInput_S
    Global jinst:UnitRTSFormInput_S
    Field DECAL_ID:JInteger

    Function jc:UnitRTSFormInput_S()
        If jinst = Null Then
            jinst = New UnitRTSFormInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DECAL_ID = SmallIntegerSingletonFactory_S.getInstance().getAt(23)
    End Method
End Type

Function jcast_UnitRTSFormInput_rtslayer:RTSLayer(o:Object)
    Return RTSLayer(o)
End Function

