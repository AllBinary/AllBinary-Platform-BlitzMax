' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses BasicConstantVelocityMovement VelocityProperties BasicDecimal GravityUtil AllBinaryGameLayer Exception

Type SimpleGravityVelocityMovement Extends BasicConstantVelocityMovement
    Field gravityUtil_SimpleGravityVelocityMovement_t:GravityUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SimpleGravityVelocityMovement()
        Self.gravityUtil_SimpleGravityVelocityMovement_t = GravityUtil_S.getInstance()
    End Method
    

    Method jinit_SimpleGravityVelocityMovement:SimpleGravityVelocityMovement(speedBasicDecimal:BasicDecimal)
        Self.jinit_BasicConstantVelocityMovement(speedBasicDecimal, New VelocityProperties.jinit_VelocityProperties(Int(speedBasicDecimal.getUnscaled()), Int(speedBasicDecimal.getUnscaled())))
        Self.jfields_SimpleGravityVelocityMovement()
        Return Self
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        Self.gravityUtil_SimpleGravityVelocityMovement_t.process(Self.getVelocityProperties(), Self.gravityUtil_SimpleGravityVelocityMovement_t.GAME_GRAVITY_VELOCITY)
        Super.process(layer)
    End Method
End Type

Type SimpleGravityVelocityMovement_S
    Global jinst:SimpleGravityVelocityMovement_S

    Function jc:SimpleGravityVelocityMovement_S()
        If jinst = Null Then
            jinst = New SimpleGravityVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

