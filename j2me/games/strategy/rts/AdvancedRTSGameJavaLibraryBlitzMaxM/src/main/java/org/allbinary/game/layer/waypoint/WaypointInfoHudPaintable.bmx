' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses SelectionHudPaintable KeyValueDrawString NullPathFindingLayer PathFindingLayerInterface Font Graphics RTSLayer

Type WaypointInfoHudPaintable Extends SelectionHudPaintable
    Field keyvalueDrawString_WaypointInfoHudPaintable_t:KeyValueDrawString
    Field rtsLayerP:PathFindingLayerInterface
    Field textLine2Y_WaypointInfoHudPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WaypointInfoHudPaintable()
        Self.rtsLayerP = NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER
    End Method
    

    Method jinit_WaypointInfoHudPaintable:WaypointInfoHudPaintable()
        Self.jinit_SelectionHudPaintable()
        Self.jfields_WaypointInfoHudPaintable()
        Self.keyvalueDrawString_WaypointInfoHudPaintable_t = New KeyValueDrawString.jinit_KeyValueDrawString("Owner: ", Self.textX)
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Super.updateMeasurement(graphics_l)
        Local font_l:Font = graphics_l.getFont()
        Self.textLine2Y_WaypointInfoHudPaintable = (Self.y + font_l.getHeight())
    End Method
    

    Method updateSelectionInfo()
        Local rtsLayer_l:RTSLayer = RTSLayer(Self.rtsLayerP)
        Self.setName(rtsLayer_l.getName())
        Self.setAnimationInterface(rtsLayer_l.getVerticleBuildAnimationInterface())
        Self.keyvalueDrawString_WaypointInfoHudPaintable_t.update(rtsLayer_l.getParentLayer().getName())
    End Method
    

    Method setRtsLayer(rtsLayer_l:RTSLayer)
        Self.rtsLayerP = rtsLayer_l
    End Method
    

    Method getRtsLayer:PathFindingLayerInterface()
        Return Self.rtsLayerP
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
        Self.keyvalueDrawString_WaypointInfoHudPaintable_t.paint(graphics_l, Self.textLine2Y_WaypointInfoHudPaintable)
        Self.getAnimationInterface().paintXY(graphics_l, Self.imageX, Self.y)
    End Method
End Type

Type WaypointInfoHudPaintable_S
    Global jinst:WaypointInfoHudPaintable_S

    Function jc:WaypointInfoHudPaintable_S()
        If jinst = Null Then
            jinst = New WaypointInfoHudPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

