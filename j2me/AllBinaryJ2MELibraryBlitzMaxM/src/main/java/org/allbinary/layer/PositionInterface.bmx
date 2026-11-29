' Generated Code Do Not Modify
' package org.allbinary.layer
' juses

Interface PositionInterface
    Method setPosition(x:Int, y:Int, z:Int)
End Interface

Type PositionInterface_S
    Global jinst:PositionInterface_S

    Function jc:PositionInterface_S()
        If jinst = Null Then
            jinst = New PositionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

