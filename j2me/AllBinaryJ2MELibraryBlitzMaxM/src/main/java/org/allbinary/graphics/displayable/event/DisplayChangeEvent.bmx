' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.event
' juses AllBinaryEventObject

Type DisplayChangeEvent Extends AllBinaryEventObject
    

    Method jinit_DisplayChangeEvent:DisplayChangeEvent(anyType:Object)
        Self.jinit_AllBinaryEventObject(anyType)
        Return Self
    End Method
End Type

Type DisplayChangeEvent_S
    Global jinst:DisplayChangeEvent_S

    Function jc:DisplayChangeEvent_S()
        If jinst = Null Then
            jinst = New DisplayChangeEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

