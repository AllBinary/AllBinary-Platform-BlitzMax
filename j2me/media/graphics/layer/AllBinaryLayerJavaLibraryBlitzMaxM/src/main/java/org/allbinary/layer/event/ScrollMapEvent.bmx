' Generated Code Do Not Modify
' package org.allbinary.layer.event
' juses AllBinaryEventObject

Type ScrollMapEvent Extends AllBinaryEventObject
    Field dx_ScrollMapEvent:Int
    Field dy_ScrollMapEvent:Int
    

    Method jinit_ScrollMapEvent:ScrollMapEvent(anyType:Object)
        Self.jinit_AllBinaryEventObject(anyType)
        Return Self
    End Method
    

    Method setDx(dx:Int)
        Self.dx_ScrollMapEvent = dx
    End Method
    

    Method getDx:Int()
        Return Self.dx_ScrollMapEvent
    End Method
    

    Method setDy(dy:Int)
        Self.dy_ScrollMapEvent = dy
    End Method
    

    Method getDy:Int()
        Return Self.dy_ScrollMapEvent
    End Method
    

    Method setDxDy(dx:Int, dy:Int)
        Self.dx_ScrollMapEvent = dx
        Self.dy_ScrollMapEvent = dy
    End Method
End Type

Type ScrollMapEvent_S
    Global jinst:ScrollMapEvent_S

    Function jc:ScrollMapEvent_S()
        If jinst = Null Then
            jinst = New ScrollMapEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

