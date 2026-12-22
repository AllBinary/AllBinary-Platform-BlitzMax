' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses Movement VelocityInterfaceCompositeInterface BasicVelocityProperties BasicDecimal AxisMathVectorUtil AngleFactory AllBinaryLayer AllBinaryGameLayer Exception

Type BasicConstantVelocityMovement Extends Movement Implements VelocityInterfaceCompositeInterface
    Field velocityProperties_BasicConstantVelocityMovement:BasicVelocityProperties
    Field speedBasicDecimal_BasicConstantVelocityMovement:BasicDecimal
    Field axisMathVectorUtil_BasicConstantVelocityMovement_t:AxisMathVectorUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicConstantVelocityMovement()
        Self.speedBasicDecimal_BasicConstantVelocityMovement = BasicDecimal_S.jc().ZERO_BIGDECIMAL
        Self.axisMathVectorUtil_BasicConstantVelocityMovement_t = AxisMathVectorUtil_S.getInstance()
    End Method
    

    Method jinit_BasicConstantVelocityMovement:BasicConstantVelocityMovement(basicDecimal_l:BasicDecimal, velocityProperties:BasicVelocityProperties)
        Self.jinit_Movement()
        Self.jfields_BasicConstantVelocityMovement()
        Self.setSpeedBasicDecimal(basicDecimal_l)
        Self.velocityProperties_BasicConstantVelocityMovement = velocityProperties
        Return Self
    End Method
    

    Method init(speedBasicDecimal:BasicDecimal, angle:Int, otherAngle:Int)
        Self.speedBasicDecimal_BasicConstantVelocityMovement = speedBasicDecimal
        Local angleFactory_l:AngleFactory = AngleFactory_S.getInstance()
        Local jhaN70346:Angle = angleFactory_l.getAt(angle); Self.velocityProperties_BasicConstantVelocityMovement.setVelocityWithBigDecimal(speedBasicDecimal, jhaN70346, angleFactory_l.getAt(otherAngle))
    End Method
    

    Method moveOutsideRadius(layer:AllBinaryLayer, radius:Long, angle:Int, otherAngle:Int)
        Local scaleFactorValue:Int = Self.speedBasicDecimal_BasicConstantVelocityMovement.getScaledFactorValue()
        Local xVector:Int = Int((Self.axisMathVectorUtil_BasicConstantVelocityMovement_t.calculateX(radius, angle) / JR.nzL(Long(scaleFactorValue))))
        Local yVector:Int = Int((Self.axisMathVectorUtil_BasicConstantVelocityMovement_t.calculateY(radius, angle) / JR.nzL(Long(scaleFactorValue))))
        Local zVector:Int = Int((Self.axisMathVectorUtil_BasicConstantVelocityMovement_t.calculateZ(radius, otherAngle) / JR.nzL(Long(scaleFactorValue))))
        layer.moveDXYZ(xVector, yVector, zVector)
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        Local jhaN70936:Int = Self.velocityProperties_BasicConstantVelocityMovement.getVelocityXBasicDecimalP().getScaled(); Local jhaN70963:Int = Self.velocityProperties_BasicConstantVelocityMovement.getVelocityYBasicDecimalP().getScaled(); layer.moveDXYZ(jhaN70936, jhaN70963, Self.velocityProperties_BasicConstantVelocityMovement.getVelocityZBasicDecimalP().getScaled())
    End Method
    

    Method toString:String()
        Return Self.velocityProperties_BasicConstantVelocityMovement.toString()
    End Method
    

    Method stop()
        Self.velocityProperties_BasicConstantVelocityMovement.zero()
    End Method
    

    Method getVelocityProperties:BasicVelocityProperties()
        Return Self.velocityProperties_BasicConstantVelocityMovement
    End Method
    

    Method setVelocityProperties(velocityProperties:BasicVelocityProperties)
        Self.velocityProperties_BasicConstantVelocityMovement = velocityProperties
    End Method
    

    Method setSpeedBasicDecimal(speedBasicDecimal:BasicDecimal)
        Self.speedBasicDecimal_BasicConstantVelocityMovement = speedBasicDecimal
    End Method
    

    Method getSpeedBasicDecimal:BasicDecimal()
        Return Self.speedBasicDecimal_BasicConstantVelocityMovement
    End Method
End Type

Type BasicConstantVelocityMovement_S
    Global jinst:BasicConstantVelocityMovement_S

    Function jc:BasicConstantVelocityMovement_S()
        If jinst = Null Then
            jinst = New BasicConstantVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

