' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses Paintable StateControlledInterface

Type StatePaintable Extends Paintable Implements StateControlledInterface
    

    Method jinit_StatePaintable:StatePaintable()
        Self.jinit_Paintable()
        Return Self
    End Method
    

    Method setState(state:Int)
    End Method
End Type

Type StatePaintable_S
    Global jinst:StatePaintable_S

    Function jc:StatePaintable_S()
        If jinst = Null Then
            jinst = New StatePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

