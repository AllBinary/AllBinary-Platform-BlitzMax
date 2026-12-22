' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses Movement BasicVelocityProperties BasicDecimal AxisMathVectorUtil AngleFactory AllBinaryLayer AllBinaryGameLayer Exception

Type ConstantVelocityNotifyViewChangeMovement Extends Movement
    Field basicVelocityProperties_t:BasicVelocityProperties
    Field speedBasicDecimal_ConstantVelocityNotifyViewChangeMovement:BasicDecimal
    Field axisMathVectorUtil_ConstantVelocityNotifyViewChangeMovement_t:AxisMathVectorUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ConstantVelocityNotifyViewChangeMovement()
        Self.axisMathVectorUtil_ConstantVelocityNotifyViewChangeMovement_t = AxisMathVectorUtil_S.getInstance()
    End Method
    

    Method jinit_ConstantVelocityNotifyViewChangeMovement:ConstantVelocityNotifyViewChangeMovement()
        Self.jinit_Movement()
        Self.jfields_ConstantVelocityNotifyViewChangeMovement()
        Self.speedBasicDecimal_ConstantVelocityNotifyViewChangeMovement = BasicDecimal_S.jc().ZERO_BIGDECIMAL
        Self.basicVelocityProperties_t = New BasicVelocityProperties.jinit_BasicVelocityProperties()
        Return Self
    End Method
    

    Method init(speedBasicDecimal:BasicDecimal, angle:Int, otherAngle:Int)
        Self.speedBasicDecimal_ConstantVelocityNotifyViewChangeMovement = speedBasicDecimal
        Local angleFactory_l:AngleFactory = AngleFactory_S.getInstance()
        Local jhaN70217:Angle = angleFactory_l.getAt(angle); Self.basicVelocityProperties_t.setVelocityWithBigDecimal(speedBasicDecimal, jhaN70217, angleFactory_l.getAt(otherAngle))
    End Method
    

    Method moveOutsideRadius(layer:AllBinaryLayer, radius:Long, angle:Int, otherAngle:Int)
        Local scaleFactorValue:Int = Self.speedBasicDecimal_ConstantVelocityNotifyViewChangeMovement.getScaledFactorValue()
        Local xVector:Int = Int((Self.axisMathVectorUtil_ConstantVelocityNotifyViewChangeMovement_t.calculateX(radius, angle) / JR.nzL(Long(scaleFactorValue))))
        Local yVector:Int = Int((Self.axisMathVectorUtil_ConstantVelocityNotifyViewChangeMovement_t.calculateY(radius, angle) / JR.nzL(Long(scaleFactorValue))))
        Local zVector:Int = Int((Self.axisMathVectorUtil_ConstantVelocityNotifyViewChangeMovement_t.calculateZ(radius, otherAngle) / JR.nzL(Long(scaleFactorValue))))
        layer.moveDXYZ(xVector, yVector, zVector)
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        Local x:Int = Self.basicVelocityProperties_t.getVelocityXBasicDecimalP().getScaled()
        Local y:Int = Self.basicVelocityProperties_t.getVelocityYBasicDecimalP().getScaled()
        Local z:Int = Self.basicVelocityProperties_t.getVelocityZBasicDecimalP().getScaled()
        layer.moveDXYZ(x, y, z)
        If ((x <> 0) Or (y <> 0)) Or (z <> 0) Then
            layer.onViewPositionChangeEvent()
        End If
    End Method
    

    Method stop()
        Self.basicVelocityProperties_t.zero()
    End Method
End Type

Type ConstantVelocityNotifyViewChangeMovement_S
    Global jinst:ConstantVelocityNotifyViewChangeMovement_S

    Function jc:ConstantVelocityNotifyViewChangeMovement_S()
        If jinst = Null Then
            jinst = New ConstantVelocityNotifyViewChangeMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

