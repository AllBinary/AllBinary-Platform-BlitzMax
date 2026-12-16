' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses AdvancedRTSGameLayer AdvancedRTSProperties Health NullRTSFormInputFactory TileLayerPositionIntoViewPosition CollidableWaypointBehavior Waypoint AttackSound RemoteInfo PathFindingLayerInterface Group AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface Rectangle Exception RTSPlayerLayerInterface Graphics AllBinaryLayerManager WaypointCellPositionHistory

Type WaypointLayer Extends AdvancedRTSGameLayer
    

    Method jinit_WaypointLayer:WaypointLayer(remoteInfo_l:RemoteInfo, parentLayer:PathFindingLayerInterface, groupInterface:Group[], rootName:String, name:String, animationInterfaceFactoryInterface_l:AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l:ProceduralAnimationInterfaceFactoryInterface, rectangle_l:Rectangle, x:Int, y:Int)
        Self.jinit_AdvancedRTSGameLayer(remoteInfo_l, parentLayer, AdvancedRTSProperties_S.createProperties(), groupInterface, rootName, name, New Health.jinit_Health(1000), NullRTSFormInputFactory_S.getInstance(), animationInterfaceFactoryInterface_l, animationInterfaceFactoryInterface_l, animationInterfaceFactoryInterface_l, animationInterfaceFactoryInterface_l, animationInterfaceFactoryInterface_l, proceduralAnimationInterfaceFactoryInterface_l, rectangle_l, x, y, New TileLayerPositionIntoViewPosition.jinit_TileLayerPositionIntoViewPosition())
        Self.setCollidableInferface(New CollidableWaypointBehavior.jinit_CollidableWaypointBehavior(True))
        Self.getWaypointBehavior().setWaypoint(New Waypoint.jinit_Waypoint(Self, AttackSound_S.getInstance()))
        Self.setAnimationInterface(Self.indexedButShouldBeRotationAnimationInterface)
        Return Self
    End Method
    

    Method construct(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface)
        Self.percentCompleteP = 100
        Self.initVisibility(rtsPlayerLayerInterface_l)
    End Method
    

    Method paint(graphics_l:Graphics)
        If Self.isVisible() Then
            Super.paint(graphics_l)
        End If
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        Try
            Self.indexedButShouldBeRotationAnimationInterface.nextFrame()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "processTick", e)
        End Try
    End Method
    

    Method damage(damage:Int, damageType:Int)
    End Method
    

    Method getDamage:Int(damageType:Int)
        Return 0
    End Method
    

    Method setDestroyed(destroyed:Int)
        Super.setDestroyed(destroyed)
        If Self.isDestroyed() Then
            WaypointCellPositionHistory_S.getInstance().removeLayer(Self)
        End If
    End Method
    

    Method getType:Int()
        Return WaypointLayer_S.getStaticType()
    End Method
    

    Method isSelfUpgradeable:Int()
        Return False
    End Method
End Type

Type WaypointLayer_S
    Global jinst:WaypointLayer_S

    Function jc:WaypointLayer_S()
        If jinst = Null Then
            jinst = New WaypointLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getStaticType:Int()
        Return 4
    End Function
End Type

