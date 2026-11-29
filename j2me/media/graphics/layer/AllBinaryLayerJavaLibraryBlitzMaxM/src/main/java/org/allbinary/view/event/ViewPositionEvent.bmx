' Generated Code Do Not Modify
' package org.allbinary.view.event
' juses AllBinaryEventObject

Type ViewPositionEvent Extends AllBinaryEventObject
    

    Method jinit_ViewPositionEvent:ViewPositionEvent(anyType:Object)
        Self.jinit_AllBinaryEventObject(anyType)
        Return Self
    End Method
End Type

Type ViewPositionEvent_S
    Global jinst:ViewPositionEvent_S

    Function jc:ViewPositionEvent_S()
        If jinst = Null Then
            jinst = New ViewPositionEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

