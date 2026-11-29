' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses WaypointLayerInterface GameKeyEventSourceInterface GroupInterfaceCompositeInterface DestroyableInterface BasicArrayList Exception GeographicMapCellPositionAreaBase SelectionHudPaintable RTSLayer2LogHelper

Interface PathFindingLayerInterface Extends WaypointLayerInterface, GameKeyEventSourceInterface, GroupInterfaceCompositeInterface, DestroyableInterface
    Method getEndGeographicMapCellPositionList:BasicArrayList()
    Method shouldHandleStartSameAsEnd:Int()
    Method getGeographicMapCellPositionArea:GeographicMapCellPositionAreaBase()
    Method getHudPaintable:SelectionHudPaintable()
    Method handleCost(ownerLayer:PathFindingLayerInterface)
    Method getParentLayer:PathFindingLayerInterface()
    Method getRTSLayer2LogHelper:RTSLayer2LogHelper()
    Method setTarget(targetGameLayer:PathFindingLayerInterface)
End Interface

Type PathFindingLayerInterface_S
    Global jinst:PathFindingLayerInterface_S

    Function jc:PathFindingLayerInterface_S()
        If jinst = Null Then
            jinst = New PathFindingLayerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

