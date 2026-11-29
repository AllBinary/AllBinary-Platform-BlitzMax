' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses Graphics

Interface PaintableInterface
    Method paint(graphics_l:Graphics)
    Method paintThreed(graphics_l:Graphics)
End Interface

Type PaintableInterface_S
    Global jinst:PaintableInterface_S

    Function jc:PaintableInterface_S()
        If jinst = Null Then
            jinst = New PaintableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

