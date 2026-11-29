' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses BasicConstantVelocityMovement VelocityProperties BasicDecimal AllBinaryGameLayer Exception

Type OscillateVelocityMovement Extends BasicConstantVelocityMovement
    Field oscillateMin_OscillateVelocityMovement:Int
    Field oscillateMax_OscillateVelocityMovement:Int
    Field oscillate_OscillateVelocityMovement:Int
    Field oscillatePositive_OscillateVelocityMovement:Int
    

    Method jinit_OscillateVelocityMovement:OscillateVelocityMovement(speedBasicDecimal:BasicDecimal, oscillateMin:Int, oscillateMax:Int)
        Self.jinit_BasicConstantVelocityMovement(speedBasicDecimal, New VelocityProperties.jinit_VelocityProperties(Int(speedBasicDecimal.getUnscaled()), Int(speedBasicDecimal.getUnscaled())))
        Self.oscillateMin_OscillateVelocityMovement = oscillateMin
        Self.oscillateMax_OscillateVelocityMovement = oscillateMax
        Return Self
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        Super.process(layer)
        If Self.oscillate_OscillateVelocityMovement < Self.oscillateMin_OscillateVelocityMovement Then
            Self.oscillatePositive_OscillateVelocityMovement = True
        ElseIf Self.oscillate_OscillateVelocityMovement > Self.oscillateMax_OscillateVelocityMovement Then
            Self.oscillatePositive_OscillateVelocityMovement = False
        End If
        If Self.oscillatePositive_OscillateVelocityMovement Then
            Self.oscillate_OscillateVelocityMovement :+ 1
            Self.getVelocityProperties().getVelocityXBasicDecimalP().addint(2000)
        Else
            Self.oscillate_OscillateVelocityMovement :- 1
            Self.getVelocityProperties().getVelocityXBasicDecimalP().subtractint(2000)
        End If
    End Method
End Type

Type OscillateVelocityMovement_S
    Global jinst:OscillateVelocityMovement_S

    Function jc:OscillateVelocityMovement_S()
        If jinst = Null Then
            jinst = New OscillateVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

