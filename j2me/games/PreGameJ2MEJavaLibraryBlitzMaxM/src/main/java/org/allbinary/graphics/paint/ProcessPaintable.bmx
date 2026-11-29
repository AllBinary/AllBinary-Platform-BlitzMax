' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses Paintable

Type ProcessPaintable Extends Paintable

    Method jinit_ProcessPaintable:ProcessPaintable()
        Self.jinit_Paintable()
        Return Self
    End Method
    

    Method process()
    End Method
End Type

Type ProcessPaintable_S
    Global jinst:ProcessPaintable_S

    Function jc:ProcessPaintable_S()
        If jinst = Null Then
            jinst = New ProcessPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

