' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses LocationPaintable Graphics

Type StringLocationPaintable Extends LocationPaintable
    Field value_StringLocationPaintable:String
    

    Method jinit_StringLocationPaintable:StringLocationPaintable(value:String)
        Self.jinit_LocationPaintable()
        Self.value_StringLocationPaintable = value
        Return Self
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        graphics_l.drawString(Self.value_StringLocationPaintable, x, y, 0)
    End Method
End Type

Type StringLocationPaintable_S
    Global jinst:StringLocationPaintable_S

    Function jc:StringLocationPaintable_S()
        If jinst = Null Then
            jinst = New StringLocationPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

