' Generated Code Do Not Modify
' package org.allbinary.input.event
' juses AllBinaryEventObject

Type VirtualKeyboardEvent Extends AllBinaryEventObject
    

    Method jinit_VirtualKeyboardEvent:VirtualKeyboardEvent(anyType:Object)
        Self.jinit_AllBinaryEventObject(anyType)
        Return Self
    End Method
End Type

Type VirtualKeyboardEvent_S
    Global jinst:VirtualKeyboardEvent_S

    Function jc:VirtualKeyboardEvent_S()
        If jinst = Null Then
            jinst = New VirtualKeyboardEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

