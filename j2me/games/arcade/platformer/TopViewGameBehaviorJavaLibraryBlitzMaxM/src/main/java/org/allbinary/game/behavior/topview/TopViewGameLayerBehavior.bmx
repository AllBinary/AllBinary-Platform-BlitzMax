' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview
' juses GameLayerBehavior VelocityProperties BasicAccelerationProperties InitialJumpBehavior

Type TopViewGameLayerBehavior Extends GameLayerBehavior
    Field maxGravityActionIndex:Int
    Field isJumpAction:Int
    Field isJumpOver:Int
    Field isFallingWithoutJumpAttempt:Int
    Field gravityActionIndex:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TopViewGameLayerBehavior()
        Self.isJumpAction = True
        Self.isJumpOver = False
        Self.isFallingWithoutJumpAttempt = False
        Self.gravityActionIndex = 0
    End Method
    

    Method jinit_TopViewGameLayerBehavior:TopViewGameLayerBehavior(maxGravityActionIndex:Int)
        Self.jinit_GameLayerBehavior()
        Self.jfields_TopViewGameLayerBehavior()
        Self.maxGravityActionIndex = maxGravityActionIndex
        Return Self
    End Method
    

    Method gravity()
        If Self.gravityActionIndex = 0 Then
            Self.gravityActionIndex :+ 1
            Self.isFallingWithoutJumpAttempt = True
        End If
    End Method
    

    Method land(velocityProperties_l:VelocityProperties)
        velocityProperties_l.getVelocityYBasicDecimalP().setint(0)
        Self.landReset()
    End Method
    

    Method landReset()
        Self.gravityActionIndex = 0
        Self.isFallingWithoutJumpAttempt = False
        Self.isJumpAction = True
        Self.isJumpOver = False
    End Method
    

    Method up(velocityProperties_l:VelocityProperties, acceleration:BasicAccelerationProperties, jumpBehavior:InitialJumpBehavior, accelerationMultiplier:Int)
        If (Not Self.isJumpOver) Then
            If Self.gravityActionIndex < Self.maxGravityActionIndex Then
                Local acceleration2:Int = -acceleration.getForward() * accelerationMultiplier
                velocityProperties_l.getVelocityYBasicDecimalP().addint(acceleration2)
                velocityProperties_l.limitXYToForwardAndReverseMaxVelocity()
                Self.gravityActionIndex :+ 1
            Else
            End If
        Else
        End If
        If Self.isJumpAction Then
            jumpBehavior.process()
            Self.isJumpAction = False
        End If
    End Method
    

    Method inputFrames(velocityProperties_l:VelocityProperties)
        If (Self.gravityActionIndex > 0) And (velocityProperties_l.getVelocityYBasicDecimalP().getUnscaled() > 0:Long) Then
            Self.isJumpOver = True
        End If
    End Method
End Type

Type TopViewGameLayerBehavior_S
    Global jinst:TopViewGameLayerBehavior_S

    Function jc:TopViewGameLayerBehavior_S()
        If jinst = Null Then
            jinst = New TopViewGameLayerBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

