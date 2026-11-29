' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.event
' juses EventListenerInterface GeographicMapCellPositionEvent Exception

Interface GeographicMapCellPositionEventListenerInterface Extends EventListenerInterface
    Method onGeographicMapCellPositionEvent(geographicMapCellPositionEvent_l:GeographicMapCellPositionEvent)
    Method onRemoveGeographicMapCellPositionEvent(geographicMapCellPositionEvent_l:GeographicMapCellPositionEvent)
End Interface

Type GeographicMapCellPositionEventListenerInterface_S
    Global jinst:GeographicMapCellPositionEventListenerInterface_S

    Function jc:GeographicMapCellPositionEventListenerInterface_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

