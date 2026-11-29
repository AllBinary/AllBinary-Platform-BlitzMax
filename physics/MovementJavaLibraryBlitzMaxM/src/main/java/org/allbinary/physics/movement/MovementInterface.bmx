' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses BasicDecimal AllBinaryGameLayer Exception

Interface MovementInterface
    Method init(speedBasicDecimal:BasicDecimal, angle:Int, otherAngle:Int)
    Method process(layer:AllBinaryGameLayer)
    Method stop()
End Interface

Type MovementInterface_S
    Global jinst:MovementInterface_S

    Function jc:MovementInterface_S()
        If jinst = Null Then
            jinst = New MovementInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

