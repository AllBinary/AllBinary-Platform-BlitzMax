' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.event
' juses AllBinaryEventObject CellPositionFactory CellPosition GeographicMapCellPosition StringMaker StringUtil

Type GeographicMapCellPositionEvent Extends AllBinaryEventObject
    Field geographicMapCellPosition_GeographicMapCellPositionEvent:CellPosition

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellPositionEvent()
        Self.geographicMapCellPosition_GeographicMapCellPositionEvent = CellPositionFactory_S.getInstance().NONE
    End Method
    

    Method jinit_GeographicMapCellPositionEvent:GeographicMapCellPositionEvent(anyType:Object, geographicMapCellPosition_l:CellPosition)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.jfields_GeographicMapCellPositionEvent()
        Self.geographicMapCellPosition_GeographicMapCellPositionEvent = geographicMapCellPosition_l
        Return Self
    End Method
    

    Method init(anyType:Object)
        Self.setSource(anyType)
    End Method
    

    Method setGeographicMapCellPosition(geographicMapCellPosition_l:GeographicMapCellPosition)
        Self.geographicMapCellPosition_GeographicMapCellPositionEvent = geographicMapCellPosition_l
    End Method
    

    Method getGeographicMapCellPosition:GeographicMapCellPosition()
        Return jcast_GeographicMapCellPositionEvent_geographicmapcellposition(Self.geographicMapCellPosition_GeographicMapCellPositionEvent)
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("CellPositionEvent: ")
        stringBuffer.append("~nGeographicMapCellPosition: ")
        stringBuffer.append(StringUtil_S.getInstance().toString(Self.getGeographicMapCellPosition()))
        Return stringBuffer.toString()
    End Method
End Type

Type GeographicMapCellPositionEvent_S
    Global jinst:GeographicMapCellPositionEvent_S

    Function jc:GeographicMapCellPositionEvent_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_GeographicMapCellPositionEvent_geographicmapcellposition:GeographicMapCellPosition(o:Object)
    Return GeographicMapCellPosition(o)
End Function

