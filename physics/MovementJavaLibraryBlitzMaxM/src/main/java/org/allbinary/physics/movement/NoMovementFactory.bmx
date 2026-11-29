' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses Movement

Type NoMovementFactory Extends JObject
    Field movement_NoMovementFactory_t:Movement

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoMovementFactory()
        Self.movement_NoMovementFactory_t = New Movement.jinit_Movement()
    End Method

    Method jinit_NoMovementFactory:NoMovementFactory()
        Self.jfields_NoMovementFactory()
        Return Self
    End Method
    

    Method getMovmentInstance:Movement()
        Return Self.movement_NoMovementFactory_t
    End Method
End Type

Type NoMovementFactory_S
    Global jinst:NoMovementFactory_S
    Field instance:NoMovementFactory

    Function jc:NoMovementFactory_S()
        If jinst = Null Then
            jinst = New NoMovementFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoMovementFactory.jinit_NoMovementFactory()
    End Method
    

    Function getInstance:NoMovementFactory()
        Return NoMovementFactory_S.jc().instance
    End Function
End Type

