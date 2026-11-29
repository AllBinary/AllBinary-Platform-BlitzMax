' Generated Code Do Not Modify
' package org.allbinary.game.physics.velocity
' juses BasicDecimal Direction Angle

Interface BasicVelocityInterface
    Method getVelocityXBasicDecimalP:BasicDecimal()
    Method getVelocityYBasicDecimalP:BasicDecimal()
    Method zero()
    Method setVelocityWithBigDecimalAndDirection(magnitudeBasicDecimal:BasicDecimal, direction_l:Direction, otherDirection:Direction)
    Method addVelocityWithBigDecimalAndDirection(magnitudeBasicDecimal:BasicDecimal, direction_l:Direction, otherDirection:Direction)
    Method setVelocityWithDirection(magnitude:Long, direction_l:Direction, otherDirection:Direction)
    Method addVelocityWithDirection(magnitude:Long, direction_l:Direction, otherDirection:Direction)
    Method setVelocityWithBigDecimal(magnitudeBasicDecimal:BasicDecimal, angle_l:Angle, otherAngle:Angle)
    Method addVelocityWithBigDecimal(magnitudeBasicDecimal:BasicDecimal, angle_l:Angle, otherAngle:Angle)
    Method setVelocity(magnitude:Long, angle_l:Angle, otherAngle:Angle)
    Method addVelocity(magnitude:Long, angle_l:Angle, otherAngle:Angle)
    Method addVelocityi(magnitude:Long, angle_l:Int, otherAngle:Int)
End Interface

Type BasicVelocityInterface_S
    Global jinst:BasicVelocityInterface_S

    Function jc:BasicVelocityInterface_S()
        If jinst = Null Then
            jinst = New BasicVelocityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

