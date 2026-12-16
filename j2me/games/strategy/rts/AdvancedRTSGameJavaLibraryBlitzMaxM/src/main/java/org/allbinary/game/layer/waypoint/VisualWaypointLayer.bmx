' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses WaypointLayer RemoteInfo PathFindingLayerInterface Group AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface Rectangle Exception WaypointInfoHudPaintableSingleton WaypointInfoHudPaintable SelectionHudPaintable

Type VisualWaypointLayer Extends WaypointLayer
    

    Method jinit_VisualWaypointLayer:VisualWaypointLayer(remoteInfo_l:RemoteInfo, parentLayer:PathFindingLayerInterface, groupInterface:Group[], rootName:String, name:String, animationInterfaceFactoryInterface_l:AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l:ProceduralAnimationInterfaceFactoryInterface, rectangle_l:Rectangle, x:Int, y:Int)
        Self.jinit_WaypointLayer(remoteInfo_l, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface_l, proceduralAnimationInterfaceFactoryInterface_l, rectangle_l, x, y)
        Return Self
    End Method
    

    Method createHudPaintable:SelectionHudPaintable()
        Local rtsLayerHudPaintable:WaypointInfoHudPaintable = WaypointInfoHudPaintable(WaypointInfoHudPaintableSingleton_S.getInstance())
        rtsLayerHudPaintable.setBasicColorP(Self.allBinaryGameLayerManagerP.getForegroundBasicColor())
        rtsLayerHudPaintable.setRtsLayer(Self)
        Return rtsLayerHudPaintable
    End Method
    

    Method getHudPaintable:SelectionHudPaintable()
        Local rtsLayerHudPaintable:WaypointInfoHudPaintable = WaypointInfoHudPaintable(WaypointInfoHudPaintableSingleton_S.getInstance())
        Return rtsLayerHudPaintable
    End Method
End Type

Type VisualWaypointLayer_S
    Global jinst:VisualWaypointLayer_S

    Function jc:VisualWaypointLayer_S()
        If jinst = Null Then
            jinst = New VisualWaypointLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

