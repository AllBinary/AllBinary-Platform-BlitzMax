' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses NullPaintable Paintable

Type PaintableFactory Extends JObject

    Method jinit_PaintableFactory:PaintableFactory()
        Return Self
    End Method
    

    Method getInstance:Paintable()
        Return NullPaintable_S.getInstance()
    End Method
End Type

Type PaintableFactory_S
    Global jinst:PaintableFactory_S

    Function jc:PaintableFactory_S()
        If jinst = Null Then
            jinst = New PaintableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

