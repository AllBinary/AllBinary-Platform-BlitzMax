' Generated Code Do Not Modify
' package org.allbinary.bounds.event
' juses AllBinaryEventObject Rectangle

Type BoundsChangeEvent Extends AllBinaryEventObject
    

    Method jinit_BoundsChangeEvent:BoundsChangeEvent(rectangle_l:Rectangle)
        Self.jinit_AllBinaryEventObject(rectangle_l)
        Return Self
    End Method
    

    Method getRectangle:Rectangle()
        Return Rectangle(Self.getSource())
    End Method
End Type

Type BoundsChangeEvent_S
    Global jinst:BoundsChangeEvent_S

    Function jc:BoundsChangeEvent_S()
        If jinst = Null Then
            jinst = New BoundsChangeEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

