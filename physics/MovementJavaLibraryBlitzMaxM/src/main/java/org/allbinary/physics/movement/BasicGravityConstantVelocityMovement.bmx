' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses BasicConstantVelocityMovement VelocityProperties BasicDecimal GravityUtil AllBinaryGameLayer Exception

Type BasicGravityConstantVelocityMovement Extends BasicConstantVelocityMovement
    Field gravityUtil_BasicGravityConstantVelocityMovement_t:GravityUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGravityConstantVelocityMovement()
        Self.gravityUtil_BasicGravityConstantVelocityMovement_t = GravityUtil_S.getInstance()
    End Method
    

    Method jinit_BasicGravityConstantVelocityMovement:BasicGravityConstantVelocityMovement(speedBasicDecimal:BasicDecimal)
        Self.jinit_BasicConstantVelocityMovement(speedBasicDecimal, New VelocityProperties.jinit_VelocityProperties(Int(speedBasicDecimal.getUnscaled()), Int(speedBasicDecimal.getUnscaled())))
        Self.jfields_BasicGravityConstantVelocityMovement()
        Return Self
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        Super.process(layer)
        Self.gravityUtil_BasicGravityConstantVelocityMovement_t.process(Self.getVelocityProperties(), Self.gravityUtil_BasicGravityConstantVelocityMovement_t.GAME_GRAVITY_VELOCITY)
    End Method
End Type

Type BasicGravityConstantVelocityMovement_S
    Global jinst:BasicGravityConstantVelocityMovement_S

    Function jc:BasicGravityConstantVelocityMovement_S()
        If jinst = Null Then
            jinst = New BasicGravityConstantVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

