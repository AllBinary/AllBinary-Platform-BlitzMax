' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses BasicConstantVelocityMovement BasicDecimal BasicVelocityProperties AllBinaryGameLayer Exception

Type NoBasicConstantVelocityMovement Extends BasicConstantVelocityMovement
    

    Method jinit_NoBasicConstantVelocityMovement:NoBasicConstantVelocityMovement()
        Self.jinit_BasicConstantVelocityMovement(BasicDecimal_S.jc().ZERO_BIGDECIMAL, New BasicVelocityProperties.jinit_BasicVelocityProperties())
        Return Self
    End Method
    

    Method process(layer:AllBinaryGameLayer)
    End Method
End Type

Type NoBasicConstantVelocityMovement_S
    Global jinst:NoBasicConstantVelocityMovement_S

    Function jc:NoBasicConstantVelocityMovement_S()
        If jinst = Null Then
            jinst = New NoBasicConstantVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

