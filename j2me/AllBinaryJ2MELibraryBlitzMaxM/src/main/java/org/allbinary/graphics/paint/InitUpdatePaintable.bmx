' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses Paintable InitUpdatePaintableInterface Exception

Type InitUpdatePaintable Extends Paintable Implements InitUpdatePaintableInterface
    

    Method jinit_InitUpdatePaintable:InitUpdatePaintable()
        Self.jinit_Paintable()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method update()
    End Method
End Type

Type InitUpdatePaintable_S
    Global jinst:InitUpdatePaintable_S

    Function jc:InitUpdatePaintable_S()
        If jinst = Null Then
            jinst = New InitUpdatePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

