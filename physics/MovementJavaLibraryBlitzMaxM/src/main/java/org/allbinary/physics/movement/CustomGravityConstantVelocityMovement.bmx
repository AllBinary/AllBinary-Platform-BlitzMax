' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses BasicConstantVelocityMovement VelocityProperties BasicDecimal GravityUtil AllBinaryGameLayer Exception

Type CustomGravityConstantVelocityMovement Extends BasicConstantVelocityMovement
    Field customGravity_CustomGravityConstantVelocityMovement:Int
    Field gravityUtil_CustomGravityConstantVelocityMovement_t:GravityUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomGravityConstantVelocityMovement()
        Self.gravityUtil_CustomGravityConstantVelocityMovement_t = GravityUtil_S.getInstance()
    End Method
    

    Method jinit_CustomGravityConstantVelocityMovement:CustomGravityConstantVelocityMovement(speedBasicDecimal:BasicDecimal, customGravity:Int)
        Self.jinit_BasicConstantVelocityMovement(speedBasicDecimal, New VelocityProperties.jinit_VelocityProperties(Int(speedBasicDecimal.getUnscaled()), Int(speedBasicDecimal.getUnscaled())))
        Self.jfields_CustomGravityConstantVelocityMovement()
        Self.customGravity_CustomGravityConstantVelocityMovement = customGravity
        Return Self
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        Super.process(layer)
        Self.gravityUtil_CustomGravityConstantVelocityMovement_t.process(Self.getVelocityProperties(), Self.customGravity_CustomGravityConstantVelocityMovement)
        Local velocityProperties_l:VelocityProperties = jcast_CustomGravityConstantVelocityMovement_velocityproperties(Self.getVelocityProperties())
        velocityProperties_l.limitMaxYForwardVelocity()
    End Method
End Type

Type CustomGravityConstantVelocityMovement_S
    Global jinst:CustomGravityConstantVelocityMovement_S

    Function jc:CustomGravityConstantVelocityMovement_S()
        If jinst = Null Then
            jinst = New CustomGravityConstantVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_CustomGravityConstantVelocityMovement_velocityproperties:VelocityProperties(o:Object)
    Return VelocityProperties(o)
End Function

