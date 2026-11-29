' Generated Code Do Not Modify
' package org.allbinary.direction
' juses Direction Angle

Interface DirectionalInterface
    Method setFrameByDirection(direction_l:Direction)
    Method setFrameToAngle(angle_l:Angle)
    Method adjustFrameToAngle(newAngle:Angle)
    Method adjustFrame(angle_l:Int)
End Interface

Type DirectionalInterface_S
    Global jinst:DirectionalInterface_S

    Function jc:DirectionalInterface_S()
        If jinst = Null Then
            jinst = New DirectionalInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

