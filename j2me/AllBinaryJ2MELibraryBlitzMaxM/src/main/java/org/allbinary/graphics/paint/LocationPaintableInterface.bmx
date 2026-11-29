' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses Graphics

Interface LocationPaintableInterface
    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
End Interface

Type LocationPaintableInterface_S
    Global jinst:LocationPaintableInterface_S

    Function jc:LocationPaintableInterface_S()
        If jinst = Null Then
            jinst = New LocationPaintableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

