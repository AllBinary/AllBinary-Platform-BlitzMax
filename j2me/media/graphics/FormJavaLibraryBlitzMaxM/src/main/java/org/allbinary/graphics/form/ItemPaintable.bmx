' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses Graphics

Type ItemPaintable Extends JObject

    Method jinit_ItemPaintable:ItemPaintable()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics, currentIndex:Int, x:Int, y:Int)
    End Method
End Type

Type ItemPaintable_S
    Global jinst:ItemPaintable_S

    Function jc:ItemPaintable_S()
        If jinst = Null Then
            jinst = New ItemPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

