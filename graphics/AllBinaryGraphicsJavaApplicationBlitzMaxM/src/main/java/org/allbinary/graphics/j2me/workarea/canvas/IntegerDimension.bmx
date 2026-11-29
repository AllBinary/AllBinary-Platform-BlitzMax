' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.canvas
' juses

Type IntegerDimension Extends JObject
    Field width_IntegerDimension:Int
    Field height_IntegerDimension:Int
    

    Method jinit_IntegerDimension:IntegerDimension(width:Int, height:Int)
        Self.setWidth(width)
        Self.setHeight(height)
        Return Self
    End Method
    

    Method getWidth:Int()
        Return Self.width_IntegerDimension
    End Method
    

    Method setWidth(width:Int)
        Self.width_IntegerDimension = width
    End Method
    

    Method getHeight:Int()
        Return Self.height_IntegerDimension
    End Method
    

    Method setHeight(height:Int)
        Self.height_IntegerDimension = height
    End Method
End Type

Type IntegerDimension_S
    Global jinst:IntegerDimension_S

    Function jc:IntegerDimension_S()
        If jinst = Null Then
            jinst = New IntegerDimension_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

