' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses Movement VelocityInterfaceCompositeInterface BasicVelocityProperties BasicDecimal AxisMathVectorUtil AngleFactory AllBinaryLayer AllBinaryGameLayer Exception

Type NoZBasicConstantVelocityMovement Extends Movement Implements VelocityInterfaceCompositeInterface
    Field velocityProperties_NoZBasicConstantVelocityMovement:BasicVelocityProperties
    Field speedBasicDecimal_NoZBasicConstantVelocityMovement:BasicDecimal
    Field axisMathVectorUtil_NoZBasicConstantVelocityMovement_t:AxisMathVectorUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoZBasicConstantVelocityMovement()
        Self.speedBasicDecimal_NoZBasicConstantVelocityMovement = BasicDecimal_S.jc().ZERO_BIGDECIMAL
        Self.axisMathVectorUtil_NoZBasicConstantVelocityMovement_t = AxisMathVectorUtil_S.getInstance()
    End Method
    

    Method jinit_NoZBasicConstantVelocityMovement:NoZBasicConstantVelocityMovement(basicDecimal_l:BasicDecimal, velocityProperties:BasicVelocityProperties)
        Self.jinit_Movement()
        Self.jfields_NoZBasicConstantVelocityMovement()
        Self.setSpeedBasicDecimal(basicDecimal_l)
        Self.velocityProperties_NoZBasicConstantVelocityMovement = velocityProperties
        Return Self
    End Method
    

    Method init(speedBasicDecimal:BasicDecimal, angle:Int, otherAngle:Int)
        Self.speedBasicDecimal_NoZBasicConstantVelocityMovement = speedBasicDecimal
        Local angleFactory_l:AngleFactory = AngleFactory_S.getInstance()
        Local jhaN70346:Angle = angleFactory_l.getAt(angle); Self.velocityProperties_NoZBasicConstantVelocityMovement.setVelocityWithBigDecimal(speedBasicDecimal, jhaN70346, angleFactory_l.getAt(otherAngle))
    End Method
    

    Method moveOutsideRadius(layer:AllBinaryLayer, radius:Long, angle:Int, otherAngle:Int)
        Local scaleFactorValue:Int = Self.speedBasicDecimal_NoZBasicConstantVelocityMovement.getScaledFactorValue()
        Local xVector:Int = Int((Self.axisMathVectorUtil_NoZBasicConstantVelocityMovement_t.calculateX(radius, angle) / JR.nzL(Long(scaleFactorValue))))
        Local yVector:Int = Int((Self.axisMathVectorUtil_NoZBasicConstantVelocityMovement_t.calculateY(radius, angle) / JR.nzL(Long(scaleFactorValue))))
        layer.moveDXYZ(xVector, yVector, 0)
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        Local jhaN70850:Int = Self.velocityProperties_NoZBasicConstantVelocityMovement.getVelocityXBasicDecimalP().getScaled(); layer.moveDXYZ(jhaN70850, Self.velocityProperties_NoZBasicConstantVelocityMovement.getVelocityYBasicDecimalP().getScaled(), 0)
    End Method
    

    Method toString:String()
        Return Self.velocityProperties_NoZBasicConstantVelocityMovement.toString()
    End Method
    

    Method stop()
        Self.velocityProperties_NoZBasicConstantVelocityMovement.zero()
    End Method
    

    Method getVelocityProperties:BasicVelocityProperties()
        Return Self.velocityProperties_NoZBasicConstantVelocityMovement
    End Method
    

    Method setVelocityProperties(velocityProperties:BasicVelocityProperties)
        Self.velocityProperties_NoZBasicConstantVelocityMovement = velocityProperties
    End Method
    

    Method setSpeedBasicDecimal(speedBasicDecimal:BasicDecimal)
        Self.speedBasicDecimal_NoZBasicConstantVelocityMovement = speedBasicDecimal
    End Method
    

    Method getSpeedBasicDecimal:BasicDecimal()
        Return Self.speedBasicDecimal_NoZBasicConstantVelocityMovement
    End Method
End Type

Type NoZBasicConstantVelocityMovement_S
    Global jinst:NoZBasicConstantVelocityMovement_S

    Function jc:NoZBasicConstantVelocityMovement_S()
        If jinst = Null Then
            jinst = New NoZBasicConstantVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

