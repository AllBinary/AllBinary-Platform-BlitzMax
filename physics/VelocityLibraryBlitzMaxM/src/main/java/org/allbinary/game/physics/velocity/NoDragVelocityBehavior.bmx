' Generated Code Do Not Modify
' package org.allbinary.game.physics.velocity
' juses VelocityBehaviorBase

Type NoDragVelocityBehavior Extends VelocityBehaviorBase

    Method jinit_NoDragVelocityBehavior:NoDragVelocityBehavior()
        Self.jinit_VelocityBehaviorBase()
        Return Self
    End Method
End Type

Type NoDragVelocityBehavior_S
    Global jinst:NoDragVelocityBehavior_S
    Field instance:NoDragVelocityBehavior

    Function jc:NoDragVelocityBehavior_S()
        If jinst = Null Then
            jinst = New NoDragVelocityBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoDragVelocityBehavior.jinit_NoDragVelocityBehavior()
    End Method
End Type

