' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses BasicConstantVelocityMovement TimeDelayHelper BasicDecimal BasicVelocityProperties GameTickTimeDelayHelperFactory AllBinaryGameLayer Exception

Type DelayedConstantVelocityMovement Extends BasicConstantVelocityMovement
    Field timeDelayHelper_DelayedConstantVelocityMovement_t:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DelayedConstantVelocityMovement()
        Self.timeDelayHelper_DelayedConstantVelocityMovement_t = New TimeDelayHelper.jinit_TimeDelayHelper(60)
    End Method
    

    Method jinit_DelayedConstantVelocityMovement:DelayedConstantVelocityMovement(basicDecimal_l:BasicDecimal, velocityProperties:BasicVelocityProperties)
        Self.jinit_BasicConstantVelocityMovement(basicDecimal_l, velocityProperties)
        Self.jfields_DelayedConstantVelocityMovement()
        Return Self
    End Method
    

    Method init(speedBasicDecimal:BasicDecimal, angle:Int, otherAngle:Int)
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        If Self.timeDelayHelper_DelayedConstantVelocityMovement_t.isTime(GameTickTimeDelayHelperFactory_S.getInstance().startTime) Then
            Super.process(layer)
        End If
    End Method
End Type

Type DelayedConstantVelocityMovement_S
    Global jinst:DelayedConstantVelocityMovement_S

    Function jc:DelayedConstantVelocityMovement_S()
        If jinst = Null Then
            jinst = New DelayedConstantVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

