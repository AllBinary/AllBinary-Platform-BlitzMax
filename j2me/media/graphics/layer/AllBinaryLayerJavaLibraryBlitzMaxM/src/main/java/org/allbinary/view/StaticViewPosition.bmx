' Generated Code Do Not Modify
' package org.allbinary.view
' juses ViewPosition

Type StaticViewPosition Extends ViewPosition
    

    Method jinit_StaticViewPosition:StaticViewPosition(x:Int, y:Int, z:Int)
        Self.jinit_ViewPosition(x, y, z)
        Return Self
    End Method
    

    Method getX:Int()
        Return Self.getRawX()
    End Method
    

    Method getY:Int()
        Return Self.getRawY()
    End Method
    

    Method getZ:Int()
        Return Self.getRawZ()
    End Method
End Type

Type StaticViewPosition_S
    Global jinst:StaticViewPosition_S

    Function jc:StaticViewPosition_S()
        If jinst = Null Then
            jinst = New StaticViewPosition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

