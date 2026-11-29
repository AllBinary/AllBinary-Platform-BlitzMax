' Generated Code Do Not Modify
' package org.allbinary.game.physics.acceleration
' juses

Type BasicAccelerationProperties Extends JObject
    Field forward_BasicAccelerationProperties:Int
    Field reverse_BasicAccelerationProperties:Int
    

    Method jinit_BasicAccelerationProperties:BasicAccelerationProperties(forward:Int, reverse:Int)
        Self.setForward(forward)
        Self.setReverse(reverse)
        Return Self
    End Method
    

    Method setReverse(reverse:Int)
        Self.reverse_BasicAccelerationProperties = reverse
    End Method
    

    Method getReverse:Int()
        Return Self.reverse_BasicAccelerationProperties
    End Method
    

    Method setForward(forward:Int)
        Self.forward_BasicAccelerationProperties = forward
    End Method
    

    Method getForward:Int()
        Return Self.forward_BasicAccelerationProperties
    End Method
End Type

Type BasicAccelerationProperties_S
    Global jinst:BasicAccelerationProperties_S

    Function jc:BasicAccelerationProperties_S()
        If jinst = Null Then
            jinst = New BasicAccelerationProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

