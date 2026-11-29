' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses ItemPaintable PaintableForm Exception

Type ItemPaintableFactory Extends ItemPaintable

    Method jinit_ItemPaintableFactory:ItemPaintableFactory()
        Self.jinit_ItemPaintable()
        Return Self
    End Method
    

    Method getInstanceItemPaintable:ItemPaintable(paintableForm_l:PaintableForm)
        Return ItemPaintableFactory_S.jc().instance
    End Method
End Type

Type ItemPaintableFactory_S
    Global jinst:ItemPaintableFactory_S
    Field instance:ItemPaintableFactory

    Function jc:ItemPaintableFactory_S()
        If jinst = Null Then
            jinst = New ItemPaintableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ItemPaintableFactory.jinit_ItemPaintableFactory()
    End Method
    

    Function getInstance:ItemPaintableFactory()
        Return ItemPaintableFactory_S.jc().instance
    End Function
End Type

