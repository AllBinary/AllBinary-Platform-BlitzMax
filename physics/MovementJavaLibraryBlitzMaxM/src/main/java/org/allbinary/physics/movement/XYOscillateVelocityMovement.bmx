' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses BasicConstantVelocityMovement VelocityProperties BasicDecimal AllBinaryGameLayer Exception

Type XYOscillateVelocityMovement Extends BasicConstantVelocityMovement
    Field oscillateMin_XYOscillateVelocityMovement:Int
    Field oscillateMax_XYOscillateVelocityMovement:Int
    Field oscillate_XYOscillateVelocityMovement:Int
    Field oscillatePositive_XYOscillateVelocityMovement:Int
    

    Method jinit_XYOscillateVelocityMovement:XYOscillateVelocityMovement(speedBasicDecimal:BasicDecimal, oscillateMin:Int, oscillateMax:Int)
        Self.jinit_BasicConstantVelocityMovement(speedBasicDecimal, New VelocityProperties.jinit_VelocityProperties(Int(speedBasicDecimal.getUnscaled()), Int(speedBasicDecimal.getUnscaled())))
        Self.oscillateMin_XYOscillateVelocityMovement = oscillateMin
        Self.oscillateMax_XYOscillateVelocityMovement = oscillateMax
        Return Self
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        Super.process(layer)
        If Self.oscillate_XYOscillateVelocityMovement < Self.oscillateMin_XYOscillateVelocityMovement Then
            Self.oscillatePositive_XYOscillateVelocityMovement = True
            Self.getVelocityProperties().getVelocityYBasicDecimalP().addint(3000)
        ElseIf Self.oscillate_XYOscillateVelocityMovement > Self.oscillateMax_XYOscillateVelocityMovement Then
            Self.oscillatePositive_XYOscillateVelocityMovement = False
            Self.getVelocityProperties().getVelocityYBasicDecimalP().subtractint(3000)
        End If
        If Self.oscillatePositive_XYOscillateVelocityMovement Then
            Self.oscillate_XYOscillateVelocityMovement :+ 1
            Self.getVelocityProperties().getVelocityXBasicDecimalP().addint(5000)
        Else
            Self.oscillate_XYOscillateVelocityMovement :- 1
            Self.getVelocityProperties().getVelocityXBasicDecimalP().subtractint(5000)
        End If
    End Method
End Type

Type XYOscillateVelocityMovement_S
    Global jinst:XYOscillateVelocityMovement_S

    Function jc:XYOscillateVelocityMovement_S()
        If jinst = Null Then
            jinst = New XYOscillateVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

