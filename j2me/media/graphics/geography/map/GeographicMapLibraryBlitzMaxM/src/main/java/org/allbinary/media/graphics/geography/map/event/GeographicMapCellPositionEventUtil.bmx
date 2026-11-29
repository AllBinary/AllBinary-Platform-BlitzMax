' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.event
' juses GeographicMapCellPositionEvent GeographicMapCellPositionEventHandler CellPositionFactory GeographicMapCellPositionTracking Exception

Type GeographicMapCellPositionEventUtil Extends JObject
    Field geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil_t:GeographicMapCellPositionEvent
    Field geographicMapCellPositionEventHandler_GeographicMapCellPositionEventUtil_t:GeographicMapCellPositionEventHandler

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellPositionEventUtil()
        Self.geographicMapCellPositionEventHandler_GeographicMapCellPositionEventUtil_t = GeographicMapCellPositionEventHandler_S.getInstance()
    End Method
    

    Method jinit_GeographicMapCellPositionEventUtil:GeographicMapCellPositionEventUtil(anyType:Object)
        Self.jfields_GeographicMapCellPositionEventUtil()
        Self.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil_t = New GeographicMapCellPositionEvent.jinit_GeographicMapCellPositionEvent(anyType, CellPositionFactory_S.getInstance().NONE)
        Return Self
    End Method
    

    Method update(geographicMapCellPositionTracking_l:GeographicMapCellPositionTracking)
        Self.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil_t.setGeographicMapCellPosition(geographicMapCellPositionTracking_l.getCurrentGeographicMapCellPosition())
        Self.geographicMapCellPositionEventHandler_GeographicMapCellPositionEventUtil_t.fireEvent(Self.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil_t)
    End Method
    

    Method remove(geographicMapCellPositionTracking_l:GeographicMapCellPositionTracking)
        Self.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil_t.setGeographicMapCellPosition(geographicMapCellPositionTracking_l.getCurrentGeographicMapCellPosition())
        Self.geographicMapCellPositionEventHandler_GeographicMapCellPositionEventUtil_t.fireRemoveEvent(Self.geographicMapCellPositionEvent_GeographicMapCellPositionEventUtil_t)
    End Method
End Type

Type GeographicMapCellPositionEventUtil_S
    Global jinst:GeographicMapCellPositionEventUtil_S

    Function jc:GeographicMapCellPositionEventUtil_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionEventUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

