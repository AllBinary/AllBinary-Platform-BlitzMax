' Generated Code Do Not Modify
' package org.allbinary.game.layer.unit
' juses CollidableRTSBehavior LayerPartialCellPositionsUtil AdvancedRTSGameLayer UnitLayer CollidableCompositeLayer Exception SteeringVisitor LogUtil NullUtil BooleanFactory CommonStrings AngleInfo GameKeyEventFactory Canvas BasicArrayList GeographicMapCompositeInterface BasicGeographicMap DropCellPositionHistory TiledLayerUtil AllBinaryTiledLayer

Type CollidableUnitBehavior Extends CollidableRTSBehavior
    Field layerPartialCellPositionsUtil_CollidableUnitBehavior_t:LayerPartialCellPositionsUtil
    Field simpleSteeringVisitor_CollidableUnitBehavior_t:CollidableUnitBehavior_SimpleSteeringVisitor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CollidableUnitBehavior()
        Self.layerPartialCellPositionsUtil_CollidableUnitBehavior_t = LayerPartialCellPositionsUtil_S.getInstance()
        Self.simpleSteeringVisitor_CollidableUnitBehavior_t = New CollidableUnitBehavior_SimpleSteeringVisitor.jinit_CollidableUnitBehavior_SimpleSteeringVisitor(Self)
    End Method
    

    Method jinit_CollidableUnitBehavior:CollidableUnitBehavior(collidable:Int)
        Self.jinit_CollidableRTSBehavior(collidable)
        Self.jfields_CollidableUnitBehavior()
        Return Self
    End Method
    

    Method collideNone(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface:CollidableCompositeLayer)
        Self.chase(ownerLayer, collidableInterfaceCompositeInterface)
        Local rtsLayer:AdvancedRTSGameLayer = AdvancedRTSGameLayer(collidableInterfaceCompositeInterface)
        If rtsLayer.getType() = UnitLayer_S.getStaticType() Then
            Self.collideUnit(ownerLayer, UnitLayer(rtsLayer))
        End If
    End Method
    

    Method steer:Int(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface:CollidableCompositeLayer)
        Local ownerUnitLayer:UnitLayer = UnitLayer(ownerLayer)
        Local unitLayer_l:UnitLayer = UnitLayer(collidableInterfaceCompositeInterface)
        Local angleInfo2:AngleInfo = AngleInfo(unitLayer_l.getRotationAnimationInterface().getAngleInfoP())
        Local angleInfo_l:AngleInfo = AngleInfo(ownerUnitLayer.getRotationAnimationInterface().getAngleInfoP())
        Local angle:Int = angleInfo_l.getAngle() - angleInfo2.getAngle()
        If (angle < 90) Or (angle > 270) Then
            Return True
        ElseIf (angle >= 90) Or (angle <= 270) Then
            ownerUnitLayer.getGameKeyEventList().add(GameKeyEventFactory_S.getInstance().getInstanceForKey(ownerUnitLayer, Canvas_S.jc().RIGHT))
            Return False
        End If
        Throw New Exception.jinit_Exception("Error")
    End Method
    

    Method chase(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface:CollidableCompositeLayer)
        Local rtsLayer:AdvancedRTSGameLayer = AdvancedRTSGameLayer(collidableInterfaceCompositeInterface)
        If rtsLayer.getType() = UnitLayer_S.getStaticType() Then
            If (Not Self.simpleSteeringVisitor_CollidableUnitBehavior_t.getList().contains(collidableInterfaceCompositeInterface)) Then
                Self.simpleSteeringVisitor_CollidableUnitBehavior_t.getList().add(collidableInterfaceCompositeInterface)
            End If
            Local ownerUnitLayer:UnitLayer = UnitLayer(ownerLayer)
            Local list:BasicArrayList = BasicArrayList(ownerUnitLayer.getUnitWaypointBehavior().getSteeringVisitorList())
            If (Not list.contains(Self.simpleSteeringVisitor_CollidableUnitBehavior_t)) Then
                list.add(Self.simpleSteeringVisitor_CollidableUnitBehavior_t)
            End If
        End If
    End Method
    

    Method collideUnit(ownerLayer:CollidableCompositeLayer, unitLayer_l:UnitLayer)
        Local ownerUnitLayer:UnitLayer = UnitLayer(ownerLayer)
        Local partialPositionList:BasicArrayList = BasicArrayList(UnitLayer_S.getPartialpositionlist())
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(ownerUnitLayer.allBinaryGameLayerManagerP)
        Local geographicMapInterface:BasicGeographicMap = geographicMapCompositeInterface_l.getGeographicMapInterface()[0]
        Local basicGeographicMap_l:BasicGeographicMap = geographicMapInterface
        Local dropCellPositionHistory_l:DropCellPositionHistory = DropCellPositionHistory(DropCellPositionHistory_S.getInstance())
        Local tiledLayerUtil_l:TiledLayerUtil = TiledLayerUtil(TiledLayerUtil_S.getInstance())
        Local tiledLayer:AllBinaryTiledLayer = basicGeographicMap_l.getAllBinaryTiledLayer()
        If (ownerLayer.getXP() < unitLayer_l.getXP()) And (ownerLayer.getX2() > unitLayer_l.getXP()) Then
            Local diff:Int = ownerLayer.getWidth() + 1
            Self.layerPartialCellPositionsUtil_CollidableUnitBehavior_t.getAllDXY(basicGeographicMap_l, ownerLayer, -diff, 0, partialPositionList)
            If (Not dropCellPositionHistory_l.anyCellPositionWithDrop(partialPositionList)) Then
                Local x:Int = unitLayer_l.getXP() - diff
                Local y:Int = ownerLayer.getYP()
                x = tiledLayerUtil_l.keepOnMapX(tiledLayer, x, ownerLayer.getWidth())
                y = tiledLayerUtil_l.keepOnMapY(tiledLayer, y, ownerLayer.getHeight())
                ownerLayer.setPosition(x, y, ownerLayer.getZP())
            End If
            Self.layerPartialCellPositionsUtil_CollidableUnitBehavior_t.getAllDXY(basicGeographicMap_l, unitLayer_l, diff, 0, partialPositionList)
            If (Not dropCellPositionHistory_l.anyCellPositionWithDrop(partialPositionList)) Then
                Local x:Int = unitLayer_l.getXP() + diff
                Local y:Int = unitLayer_l.getYP()
                x = tiledLayerUtil_l.keepOnMapX(tiledLayer, x, unitLayer_l.getWidth())
                y = tiledLayerUtil_l.keepOnMapY(tiledLayer, y, unitLayer_l.getHeight())
                unitLayer_l.setPosition(x, y, unitLayer_l.getZP())
            End If
        End If
        If (ownerLayer.getYP() < unitLayer_l.getYP()) And (ownerLayer.getY2() > unitLayer_l.getYP()) Then
            Local diff:Int = ownerLayer.getHeight() + 1
            Self.layerPartialCellPositionsUtil_CollidableUnitBehavior_t.getAllDXY(basicGeographicMap_l, ownerLayer, 0, -diff, partialPositionList)
            If (Not dropCellPositionHistory_l.anyCellPositionWithDrop(partialPositionList)) Then
                Local x:Int = ownerLayer.getXP()
                Local y:Int = unitLayer_l.getYP() - diff
                x = tiledLayerUtil_l.keepOnMapX(tiledLayer, x, ownerLayer.getWidth())
                y = tiledLayerUtil_l.keepOnMapY(tiledLayer, y, ownerLayer.getHeight())
                ownerLayer.setPosition(x, y, ownerLayer.getZP())
            End If
            Self.layerPartialCellPositionsUtil_CollidableUnitBehavior_t.getAllDXY(basicGeographicMap_l, unitLayer_l, 0, diff, partialPositionList)
            If (Not dropCellPositionHistory_l.anyCellPositionWithDrop(partialPositionList)) Then
                Local x:Int = unitLayer_l.getXP()
                Local y:Int = unitLayer_l.getYP() + diff
                x = tiledLayerUtil_l.keepOnMapX(tiledLayer, x, unitLayer_l.getWidth())
                y = tiledLayerUtil_l.keepOnMapY(tiledLayer, y, unitLayer_l.getHeight())
                unitLayer_l.setPosition(x, y, unitLayer_l.getZP())
            End If
        End If
    End Method
End Type

Type CollidableUnitBehavior_S
    Global jinst:CollidableUnitBehavior_S

    Function jc:CollidableUnitBehavior_S()
        If jinst = Null Then
            jinst = New CollidableUnitBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type CollidableUnitBehavior_SimpleSteeringVisitor Extends SteeringVisitor
    Field jouter_CollidableUnitBehavior_SimpleSteeringVisitor:CollidableUnitBehavior

    Method jinit_CollidableUnitBehavior_SimpleSteeringVisitor:CollidableUnitBehavior_SimpleSteeringVisitor(jouter:CollidableUnitBehavior)
        Self.jouter_CollidableUnitBehavior_SimpleSteeringVisitor = jouter
        Self.jinit_SteeringVisitor()
        Return Self
    End Method
        

        Method visit:Object(anyType:Object)
            Local logUtil_l:LogUtil = LogUtil(LogUtil_S.getInstance())
            Try
                Local ownerLayer:CollidableCompositeLayer = CollidableCompositeLayer(anyType)
                If Self.getList().size() > 0 Then
                    Local allbinaryLayer:CollidableCompositeLayer = CollidableCompositeLayer(Self.getList().get(0))
                    Local clear:Int = Self.jouter_CollidableUnitBehavior_SimpleSteeringVisitor.steer(ownerLayer, allbinaryLayer)
                    If clear Then
                        Self.getList().clear()
                        Return NullUtil_S.getInstance().NULL_OBJECT
                    End If
                    Return BooleanFactory_S.getInstance().TRUE_
                End If
                Return NullUtil_S.getInstance().NULL_OBJECT
            Catch e:Exception
                Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
                logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, "visit", e)
                Return NullUtil_S.getInstance().NULL_OBJECT
            End Try
            Return Null
        End Method
End Type

Type CollidableUnitBehavior_SimpleSteeringVisitor_S
    Global jinst:CollidableUnitBehavior_SimpleSteeringVisitor_S

    Function jc:CollidableUnitBehavior_SimpleSteeringVisitor_S()
        If jinst = Null Then
            jinst = New CollidableUnitBehavior_SimpleSteeringVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

