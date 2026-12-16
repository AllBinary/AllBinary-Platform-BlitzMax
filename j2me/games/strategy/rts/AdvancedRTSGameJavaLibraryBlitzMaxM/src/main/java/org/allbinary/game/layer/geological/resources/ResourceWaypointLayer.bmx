' Generated Code Do Not Modify
' package org.allbinary.game.layer.geological.resources
' juses WaypointLayer RemoteInfo PathFindingLayerInterface Group AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface Rectangle Exception GeologicalResourceInfoHudPaintableSingleton GeologicalResourceInfoHudPaintable SelectionHudPaintable

Type ResourceWaypointLayer Extends WaypointLayer
    

    Method jinit_ResourceWaypointLayer:ResourceWaypointLayer(remoteInfo_l:RemoteInfo, parentLayer:PathFindingLayerInterface, groupInterface:Group[], rootName:String, name:String, animationInterfaceFactoryInterface_l:AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l:ProceduralAnimationInterfaceFactoryInterface, rectangle_l:Rectangle, x:Int, y:Int)
        Self.jinit_WaypointLayer(remoteInfo_l, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface_l, proceduralAnimationInterfaceFactoryInterface_l, rectangle_l, x, y)
        Return Self
    End Method
    

    Method createHudPaintable:SelectionHudPaintable()
        Local rtsLayerHudPaintable:GeologicalResourceInfoHudPaintable = GeologicalResourceInfoHudPaintable(GeologicalResourceInfoHudPaintableSingleton_S.getInstance())
        rtsLayerHudPaintable.setBasicColorP(Self.allBinaryGameLayerManagerP.getForegroundBasicColor())
        rtsLayerHudPaintable.setRtsLayer(Self)
        Return rtsLayerHudPaintable
    End Method
    

    Method getHudPaintable:SelectionHudPaintable()
        Local rtsLayerHudPaintable:GeologicalResourceInfoHudPaintable = GeologicalResourceInfoHudPaintable(GeologicalResourceInfoHudPaintableSingleton_S.getInstance())
        Return rtsLayerHudPaintable
    End Method
End Type

Type ResourceWaypointLayer_S
    Global jinst:ResourceWaypointLayer_S

    Function jc:ResourceWaypointLayer_S()
        If jinst = Null Then
            jinst = New ResourceWaypointLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

