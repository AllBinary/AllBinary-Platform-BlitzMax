' Generated Code Do Not Modify
' package org.allbinary.view
' juses GPoint

Type ViewPositionBase Extends GPoint
    

    Method jinit_ViewPositionBase:ViewPositionBase(x:Int, y:Int, z:Int)
        Self.jinit_GPoint(x, y, z)
        Return Self
    End Method
    

    Method getX2:Int()
        Return Self.getX()
    End Method
    

    Method getY2:Int()
        Return Self.getY()
    End Method
    

    Method getZ2:Int()
        Return Self.getZ()
    End Method
    

    Method setAllbinaryLayer(allbinaryLayer:Object)
    End Method
End Type

Type ViewPositionBase_S
    Global jinst:ViewPositionBase_S
    Field NULL_VIEW_POSITION:ViewPositionBase

    Function jc:ViewPositionBase_S()
        If jinst = Null Then
            jinst = New ViewPositionBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_VIEW_POSITION = New ViewPositionBase.jinit_ViewPositionBase(0, 0, 0)
    End Method
End Type

