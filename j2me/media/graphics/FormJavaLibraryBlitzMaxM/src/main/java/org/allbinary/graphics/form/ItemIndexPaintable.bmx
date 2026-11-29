' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses Graphics ABCustomItem Exception

Type ItemIndexPaintable Extends JObject

    Method jinit_ItemIndexPaintable:ItemIndexPaintable()
        Return Self
    End Method
    

    Method paint:Int(graphics_l:Graphics, index:Int, item:ABCustomItem, dx:Int, dy:Int)
        Return 0
    End Method
End Type

Type ItemIndexPaintable_S
    Global jinst:ItemIndexPaintable_S
    Field instance:ItemIndexPaintable

    Function jc:ItemIndexPaintable_S()
        If jinst = Null Then
            jinst = New ItemIndexPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ItemIndexPaintable.jinit_ItemIndexPaintable()
    End Method
    

    Function getInstance:ItemIndexPaintable()
        Return ItemIndexPaintable_S.jc().instance
    End Function
End Type

