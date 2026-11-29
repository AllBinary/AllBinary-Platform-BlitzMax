' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses InitInterface UpdateInterface PaintableInterface

Interface InitUpdatePaintableInterface Extends InitInterface, UpdateInterface, PaintableInterface
End Interface

Type InitUpdatePaintableInterface_S
    Global jinst:InitUpdatePaintableInterface_S

    Function jc:InitUpdatePaintableInterface_S()
        If jinst = Null Then
            jinst = New InitUpdatePaintableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

