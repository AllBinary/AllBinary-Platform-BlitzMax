' Generated Code Do Not Modify
' package org.allbinary.game.physics.velocity
' juses BasicVelocityInterface

Interface VelocityInterface Extends BasicVelocityInterface
    Method getMaxForwardVelocity:Int()
    Method getMaxReverseVelocity:Int()
    Method limitMaxXYForwardVelocity()
    Method limitMaxXYReverseVelocity()
    Method limitXYToForwardAndReverseMaxVelocity()
    Method limitMaxXYVelocity(maxVelocity:Int)
    Method setMaxForwardVelocity(maxForwardVelocity:Int)
    Method setMaxReverseVelocity(maxReverseVelocity:Int)
End Interface

Type VelocityInterface_S
    Global jinst:VelocityInterface_S

    Function jc:VelocityInterface_S()
        If jinst = Null Then
            jinst = New VelocityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

