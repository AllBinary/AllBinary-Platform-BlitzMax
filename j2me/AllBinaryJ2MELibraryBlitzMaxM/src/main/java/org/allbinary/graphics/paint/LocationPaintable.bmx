' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses LocationPaintableInterface Graphics

Type LocationPaintable Extends JObject Implements LocationPaintableInterface

    Method jinit_LocationPaintable:LocationPaintable()
        Return Self
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
    End Method
End Type

Type LocationPaintable_S
    Global jinst:LocationPaintable_S
    Field instance:LocationPaintable

    Function jc:LocationPaintable_S()
        If jinst = Null Then
            jinst = New LocationPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LocationPaintable.jinit_LocationPaintable()
    End Method
    

    Function getInstance:LocationPaintable()
        Return LocationPaintable_S.jc().instance
    End Function
End Type

