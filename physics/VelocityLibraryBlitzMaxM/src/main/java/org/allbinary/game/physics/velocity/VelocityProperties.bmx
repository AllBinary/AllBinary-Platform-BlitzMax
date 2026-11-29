' Generated Code Do Not Modify
' package org.allbinary.game.physics.velocity
' juses BasicVelocityProperties VelocityInterface

Type VelocityProperties Extends BasicVelocityProperties Implements VelocityInterface
    Field maxForwardVelocity_VelocityProperties:Int
    Field maxReverseVelocity_VelocityProperties:Int
    

    Method jinit_VelocityProperties:VelocityProperties(maxForwardVelocity:Int, maxReverseVelocity:Int)
        Self.jinit_BasicVelocityProperties()
        Self.setMaxForwardVelocity(maxForwardVelocity)
        Self.setMaxReverseVelocity(maxReverseVelocity)
        Return Self
    End Method
    

    Method getMaxForwardVelocity:Int()
        Return Self.maxForwardVelocity_VelocityProperties
    End Method
    

    Method setMaxForwardVelocity(maxForwardVelocity:Int)
        Self.maxForwardVelocity_VelocityProperties = maxForwardVelocity
    End Method
    

    Method getMaxReverseVelocity:Int()
        Return Self.maxReverseVelocity_VelocityProperties
    End Method
    

    Method setMaxReverseVelocity(maxReverseVelocity:Int)
        Self.maxReverseVelocity_VelocityProperties = maxReverseVelocity
    End Method
    

    Method limitMaxXYForwardVelocity()
        Self.limitMaxXYVelocity(Self.getMaxForwardVelocity())
    End Method
    

    Method limitMaxXYReverseVelocity()
        Self.limitMaxXYVelocity(Self.getMaxReverseVelocity())
    End Method
    

    Method limitMaxYForwardVelocity()
        Self.limitMaxYVelocity(Self.getMaxForwardVelocity())
    End Method
    

    Method limitMaxYReverseVelocity()
        Self.limitMaxYVelocity(Self.getMaxReverseVelocity())
    End Method
    

    Method limitMaxXForwardVelocity()
        Self.limitMaxXVelocity(Self.getMaxForwardVelocity())
    End Method
    

    Method limitMaxXReverseVelocity()
        Self.limitMaxXVelocity(Self.getMaxReverseVelocity())
    End Method
    

    Method isOverXYMaxForwardVelocity:Int()
        Return Self.isOverXYMaxVelocity(Self.getMaxForwardVelocity())
    End Method
    

    Method isOverXYMaxReverseVelocity:Int()
        Return Self.isOverXYMaxVelocity(Self.getMaxReverseVelocity())
    End Method
    

    Method limitXYToForwardAndReverseMaxVelocity()
        Self.limitMaxXYForwardVelocity()
        Self.limitMaxXYReverseVelocity()
    End Method
    

    Method limitMaxXYVelocity(maxVelocity:Int)
        Self.limitMaxXVelocity(maxVelocity)
        Self.limitMaxYVelocity(maxVelocity)
    End Method
    

    Method limitMaxPositiveYVelocity(maxVelocity:Int)
        If Self.velocityYBasicDecimal.getUnscaled() > Long(maxVelocity) Then
            Self.velocityYBasicDecimal.setint(maxVelocity)
        End If
    End Method
    

    Method limitMaxNegativeYVelocity(maxVelocity:Int)
        If Self.velocityYBasicDecimal.getUnscaled() < Long(-maxVelocity) Then
            Self.velocityYBasicDecimal.setint(-maxVelocity)
        End If
    End Method
    

    Method limitMaxYVelocity(maxVelocity:Int)
        Self.limitMaxPositiveYVelocity(maxVelocity)
        Self.limitMaxNegativeYVelocity(maxVelocity)
    End Method
    

    Method limitMaxXVelocity(maxVelocity:Int)
        If Self.velocityXBasicDecimal.getUnscaled() > Long(maxVelocity) Then
            Self.velocityXBasicDecimal.setint(maxVelocity)
        End If
        If Self.velocityXBasicDecimal.getUnscaled() < Long(-maxVelocity) Then
            Self.velocityXBasicDecimal.setint(-maxVelocity)
        End If
    End Method
    

    Method isOverXYMaxVelocity:Int(maxVelocity:Int)
        If Self.velocityXBasicDecimal.getUnscaled() > Long(maxVelocity) Then
            Return True
        End If
        If Self.velocityXBasicDecimal.getUnscaled() < Long(-maxVelocity) Then
            Return True
        End If
        If Self.velocityYBasicDecimal.getUnscaled() > Long(maxVelocity) Then
            Return True
        End If
        If Self.velocityYBasicDecimal.getUnscaled() < Long(-maxVelocity) Then
            Return True
        End If
        Return False
    End Method
    

    Method setVelocityi(magnitude:Long, angle:Int, otherAngle:Int)
        Super.setVelocityi(magnitude, angle, otherAngle)
        Self.limitXYToForwardAndReverseMaxVelocity()
    End Method
    

    Method addVelocityi(magnitude:Long, angle:Int, otherAngle:Int)
        Super.addVelocityi(magnitude, angle, otherAngle)
        Self.limitXYToForwardAndReverseMaxVelocity()
    End Method
End Type

Type VelocityProperties_S
    Global jinst:VelocityProperties_S
    Field NULL_VELOCITY_PROPERTIES:VelocityProperties

    Function jc:VelocityProperties_S()
        If jinst = Null Then
            jinst = New VelocityProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_VELOCITY_PROPERTIES = New VelocityProperties.jinit_VelocityProperties(0, 0)
    End Method
End Type

