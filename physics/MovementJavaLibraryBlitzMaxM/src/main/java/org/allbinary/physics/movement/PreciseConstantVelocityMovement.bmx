' Generated Code Do Not Modify
' package org.allbinary.physics.movement
' juses BasicConstantVelocityMovement BasicDecimal BasicVelocityProperties ScaleFactorFactory MathUtil AllBinaryGameLayer Exception

Type PreciseConstantVelocityMovement Extends BasicConstantVelocityMovement
    Field accumulatedX_PreciseConstantVelocityMovement:Int
    Field accumulatedY_PreciseConstantVelocityMovement:Int
    Field accumulatedZ_PreciseConstantVelocityMovement:Int
    Field factorValue_PreciseConstantVelocityMovement:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PreciseConstantVelocityMovement()
        Self.factorValue_PreciseConstantVelocityMovement = ScaleFactorFactory_S.getInstance().DEFAULT_SCALE_VALUE
    End Method
    

    Method jinit_PreciseConstantVelocityMovement:PreciseConstantVelocityMovement(basicDecimal_l:BasicDecimal, velocityProperties:BasicVelocityProperties)
        Self.jinit_BasicConstantVelocityMovement(basicDecimal_l, velocityProperties)
        Self.jfields_PreciseConstantVelocityMovement()
        Return Self
    End Method
    

    Method init(speedBasicDecimal:BasicDecimal, angle:Int, otherAngle:Int)
    End Method
    

    Method process(layer:AllBinaryGameLayer)
        Local mathUtil_l:MathUtil = MathUtil_S.getInstance()
        Local velocityProperties:BasicVelocityProperties = Self.getVelocityProperties()
        Self.accumulatedX_PreciseConstantVelocityMovement = Int((Long(Self.accumulatedX_PreciseConstantVelocityMovement) + velocityProperties.getVelocityXBasicDecimalP().getUnscaled()))
        Self.accumulatedY_PreciseConstantVelocityMovement = Int((Long(Self.accumulatedY_PreciseConstantVelocityMovement) + velocityProperties.getVelocityYBasicDecimalP().getUnscaled()))
        Self.accumulatedZ_PreciseConstantVelocityMovement = Int((Long(Self.accumulatedZ_PreciseConstantVelocityMovement) + velocityProperties.getVelocityZBasicDecimalP().getUnscaled()))
        layer.moveDXYZ(Self.accumulatedX_PreciseConstantVelocityMovement / JR.nzI(Self.factorValue_PreciseConstantVelocityMovement), Self.accumulatedY_PreciseConstantVelocityMovement / JR.nzI(Self.factorValue_PreciseConstantVelocityMovement), Self.accumulatedZ_PreciseConstantVelocityMovement / JR.nzI(Self.factorValue_PreciseConstantVelocityMovement))
        If mathUtil_l.abs(Self.accumulatedX_PreciseConstantVelocityMovement) > Self.factorValue_PreciseConstantVelocityMovement Then
            Self.accumulatedX_PreciseConstantVelocityMovement = 0
        End If
        If mathUtil_l.abs(Self.accumulatedY_PreciseConstantVelocityMovement) > Self.factorValue_PreciseConstantVelocityMovement Then
            Self.accumulatedY_PreciseConstantVelocityMovement = 0
        End If
        If mathUtil_l.abs(Self.accumulatedZ_PreciseConstantVelocityMovement) > Self.factorValue_PreciseConstantVelocityMovement Then
            Self.accumulatedZ_PreciseConstantVelocityMovement = 0
        End If
    End Method
End Type

Type PreciseConstantVelocityMovement_S
    Global jinst:PreciseConstantVelocityMovement_S

    Function jc:PreciseConstantVelocityMovement_S()
        If jinst = Null Then
            jinst = New PreciseConstantVelocityMovement_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

