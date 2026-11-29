' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses MovementInterface BasicDecimal AllBinaryGameLayer Exception

Type Movement Extends JObject Implements MovementInterface
    

    Method jinit_Movement:Movement()
        Return Self
    End Method
    

    Method init(speedBasicDecimal:BasicDecimal, angle:Int, otherAngle:Int)
    End Method
    

    Method process(layer:AllBinaryGameLayer)
    End Method
    

    Method stop()
    End Method
End Type

Type Movement_S
    Global jinst:Movement_S

    Function jc:Movement_S()
        If jinst = Null Then
            jinst = New Movement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

