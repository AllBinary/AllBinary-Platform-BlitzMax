' Generated Code Do Not Modify
' package org.allbinary.game.physics.velocity
' juses BasicVelocityInterface LogUtil BasicDecimal AxisMathVectorUtil DirectionUtil Angle Direction CommonSeps PositionStrings StringMaker StringUtil

Type BasicVelocityProperties Extends JObject Implements BasicVelocityInterface
    Field logUtil_t:LogUtil
    Field velocityXBasicDecimal:BasicDecimal
    Field velocityYBasicDecimal:BasicDecimal
    Field velocityZBasicDecimal:BasicDecimal
    Field axisMathVectorUtil_BasicVelocityProperties_t:AxisMathVectorUtil
    Field directionUtil_t:DirectionUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicVelocityProperties()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.axisMathVectorUtil_BasicVelocityProperties_t = AxisMathVectorUtil_S.getInstance()
        Self.directionUtil_t = DirectionUtil_S.getInstance()
    End Method
    

    Method jinit_BasicVelocityProperties:BasicVelocityProperties()
        Self.jfields_BasicVelocityProperties()
        Self.velocityXBasicDecimal = New BasicDecimal.jinit_BasicDecimal(0)
        Self.velocityYBasicDecimal = New BasicDecimal.jinit_BasicDecimal(0)
        Self.velocityZBasicDecimal = New BasicDecimal.jinit_BasicDecimal(0)
        Return Self
    End Method
    

    Method zero()
        Self.velocityXBasicDecimal.setint(0)
        Self.velocityYBasicDecimal.setint(0)
        Self.velocityZBasicDecimal.setint(0)
    End Method
    

    Method getVelocityXBasicDecimalP:BasicDecimal()
        Return Self.velocityXBasicDecimal
    End Method
    

    Method getVelocityYBasicDecimalP:BasicDecimal()
        Return Self.velocityYBasicDecimal
    End Method
    

    Method getVelocityZBasicDecimalP:BasicDecimal()
        Return Self.velocityZBasicDecimal
    End Method
    

    Method setVelocityWithBigDecimalAndDirection(magnitudeBasicDecimal:BasicDecimal, direction_l:Direction, otherDirection:Direction)
        Local angle_l:Angle = Self.directionUtil_t.getAngle(direction_l)
        Local otherAngle:Angle = Self.directionUtil_t.getAngle(otherDirection)
        Self.setVelocityWithBigDecimal(magnitudeBasicDecimal, angle_l, otherAngle)
    End Method
    

    Method setVelocityWithDirection(magnitude:Long, direction_l:Direction, otherDirection:Direction)
        Local angle_l:Angle = Self.directionUtil_t.getAngle(direction_l)
        Local otherAngle:Angle = Self.directionUtil_t.getAngle(otherDirection)
        Self.setVelocity(magnitude, angle_l, otherAngle)
    End Method
    

    Method addVelocityWithBigDecimalAndDirection(magnitudeBasicDecimal:BasicDecimal, direction_l:Direction, otherDirection:Direction)
        Local angle_l:Angle = Self.directionUtil_t.getAngle(direction_l)
        Local otherAngle:Angle = Self.directionUtil_t.getAngle(otherDirection)
        Self.addVelocityWithBigDecimal(magnitudeBasicDecimal, angle_l, otherAngle)
    End Method
    

    Method addVelocityWithDirection(magnitude:Long, direction_l:Direction, otherDirection:Direction)
        Local angle_l:Angle = Self.directionUtil_t.getAngle(direction_l)
        Local otherAngle:Angle = Self.directionUtil_t.getAngle(otherDirection)
        Self.addVelocity(magnitude, angle_l, otherAngle)
    End Method
    

    Method setVelocityWithBigDecimal(magnitudeBasicDecimal:BasicDecimal, angle_l:Angle, otherAngle:Angle)
        Local magnitude:Long = magnitudeBasicDecimal.getUnscaled()
        Self.setVelocity(magnitude, angle_l, otherAngle)
    End Method
    

    Method addVelocityWithBigDecimal(magnitudeBasicDecimal:BasicDecimal, angle_l:Angle, otherAngle:Angle)
        Local magnitude:Long = magnitudeBasicDecimal.getUnscaled()
        Self.addVelocity(magnitude, angle_l, otherAngle)
    End Method
    

    Method setVelocity(magnitude:Long, angle_l:Angle, otherAngle:Angle)
        Local jhaN70141:Int = angle_l.getValue(); Self.setVelocityi(magnitude, jhaN70141, otherAngle.getValue())
    End Method
    

    Method addVelocity(magnitude:Long, angle_l:Angle, otherAngle:Angle)
        Local jhaN70322:Int = angle_l.getValue(); Self.addVelocityi(magnitude, jhaN70322, otherAngle.getValue())
    End Method
    

    Method setVelocityi(magnitude:Long, angle_l:Int, otherAngle:Int)
        Local xVector:Long = (Self.axisMathVectorUtil_BasicVelocityProperties_t.calculateX(magnitude, angle_l) / JR.nzL(Long(Self.velocityXBasicDecimal.getScaledFactorValue())))
        Local yVector:Long = (Self.axisMathVectorUtil_BasicVelocityProperties_t.calculateY(magnitude, angle_l) / JR.nzL(Long(Self.velocityYBasicDecimal.getScaledFactorValue())))
        Local zVector:Long = (Self.axisMathVectorUtil_BasicVelocityProperties_t.calculateZ(magnitude, otherAngle) / JR.nzL(Long(Self.velocityZBasicDecimal.getScaledFactorValue())))
        Self.velocityXBasicDecimal.setlong(xVector)
        Self.velocityYBasicDecimal.setlong(yVector)
        Self.velocityZBasicDecimal.setlong(zVector)
    End Method
    

    Method addVelocityi(magnitude:Long, angle_l:Int, otherAngle:Int)
        Local xVector:Long = (Self.axisMathVectorUtil_BasicVelocityProperties_t.calculateX(magnitude, angle_l) / JR.nzL(Long(Self.velocityXBasicDecimal.getScaledFactorValue())))
        Local yVector:Long = (Self.axisMathVectorUtil_BasicVelocityProperties_t.calculateY(magnitude, angle_l) / JR.nzL(Long(Self.velocityYBasicDecimal.getScaledFactorValue())))
        Local zVector:Long = (Self.axisMathVectorUtil_BasicVelocityProperties_t.calculateZ(magnitude, otherAngle) / JR.nzL(Long(Self.velocityZBasicDecimal.getScaledFactorValue())))
        Self.velocityXBasicDecimal.addlong(xVector)
        Self.velocityYBasicDecimal.addlong(yVector)
        Self.velocityZBasicDecimal.addlong(zVector)
    End Method
    

    Method toString:String()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local positionStrings_l:PositionStrings = PositionStrings_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        stringBuffer.append("Velocity ")
        stringBuffer.append(positionStrings_l.X_LABEL)
        stringBuffer.append(stringUtil_l.toString(Self.velocityXBasicDecimal))
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(positionStrings_l.Y_LABEL)
        stringBuffer.append(stringUtil_l.toString(Self.velocityYBasicDecimal))
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(positionStrings_l.Z_LABEL)
        stringBuffer.append(stringUtil_l.toString(Self.velocityZBasicDecimal))
        Return stringBuffer.toString()
    End Method
End Type

Type BasicVelocityProperties_S
    Global jinst:BasicVelocityProperties_S

    Function jc:BasicVelocityProperties_S()
        If jinst = Null Then
            jinst = New BasicVelocityProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

