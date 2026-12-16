' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses JLong ScaleFactorFactory

Type BasicDecimal Extends JObject
    Field units_BasicDecimal:Long
    Field scaled_BasicDecimal:Int
    Field factor_BasicDecimal:Int
    Field factorValue_BasicDecimal:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicDecimal()
        Self.factor_BasicDecimal = ScaleFactorFactory_S.getInstance().DEFAULT_SCALE_FACTOR
        Self.factorValue_BasicDecimal = ScaleFactorFactory_S.getInstance().DEFAULT_SCALE_VALUE
    End Method
    

    Method jinit_BasicDecimal:BasicDecimal(units:Long)
        Self.jfields_BasicDecimal()
        Self.units_BasicDecimal = units
        Self.updateScaled()
        Return Self
    End Method
    

    Method setint(value:Int)
        Self.units_BasicDecimal = Long(value)
        Self.updateScaled()
    End Method
    

    Method setlong(value:Long)
        Self.units_BasicDecimal = value
        Self.updateScaled()
    End Method
    

    Method set(bigDecimal:BasicDecimal)
        Self.units_BasicDecimal = bigDecimal.getUnscaled()
        Self.updateScaled()
    End Method
    

    Method addint(value:Int)
        Self.units_BasicDecimal = Self.units_BasicDecimal + Long(value)
        Self.updateScaled()
    End Method
    

    Method addlong(value:Long)
        Self.units_BasicDecimal = Self.units_BasicDecimal + value
        Self.updateScaled()
    End Method
    

    Method add(bigDecimal:BasicDecimal)
        Self.units_BasicDecimal = Self.units_BasicDecimal + bigDecimal.getUnscaled()
        Self.updateScaled()
    End Method
    

    Method subtractint(value:Int)
        Self.units_BasicDecimal = Self.units_BasicDecimal - Long(value)
        Self.updateScaled()
    End Method
    

    Method subtractlong(value:Long)
        Self.units_BasicDecimal = Self.units_BasicDecimal - value
        Self.updateScaled()
    End Method
    

    Method subtract(bigDecimal:BasicDecimal)
        Self.units_BasicDecimal = Self.units_BasicDecimal - bigDecimal.getUnscaled()
        Self.updateScaled()
    End Method
    

    Method multiplyint(value:Int)
        Self.units_BasicDecimal = Self.units_BasicDecimal * Long(value)
        Self.updateScaled()
    End Method
    

    Method multiplylong(value:Long)
        Self.units_BasicDecimal = Self.units_BasicDecimal * value
        Self.updateScaled()
    End Method
    

    Method multiply(bigDecimal:BasicDecimal)
        Self.units_BasicDecimal = Self.units_BasicDecimal * bigDecimal.getUnscaled()
        Self.updateScaled()
    End Method
    

    Method divideint(value:Int)
        Self.units_BasicDecimal = Self.units_BasicDecimal / JR.nzL(Long(value))
        Self.updateScaled()
    End Method
    

    Method dividelong(value:Long)
        Self.units_BasicDecimal = Self.units_BasicDecimal / JR.nzL(value)
        Self.updateScaled()
    End Method
    

    Method divide(bigDecimal:BasicDecimal)
        Self.units_BasicDecimal = Self.units_BasicDecimal / JR.nzL(bigDecimal.getUnscaled())
        Self.updateScaled()
    End Method
    

    Method getUnscaled:Long()
        Return Self.units_BasicDecimal
    End Method
    

    Method updateScaled()
        Self.scaled_BasicDecimal = Int((Self.units_BasicDecimal / JR.nzL(Long(Self.factorValue_BasicDecimal))))
    End Method
    

    Method getScaled:Int()
        Return Self.scaled_BasicDecimal
    End Method
    

    Method toString:String()
        Return JLong_S.toString(Self.units_BasicDecimal)
    End Method
    

    Method getScaledFactor:Int()
        Return Self.factor_BasicDecimal
    End Method
    

    Method getScaledFactorValue:Int()
        Return Self.factorValue_BasicDecimal
    End Method
End Type

Type BasicDecimal_S
    Global jinst:BasicDecimal_S
    Field ZERO_BIGDECIMAL:BasicDecimal

    Function jc:BasicDecimal_S()
        If jinst = Null Then
            jinst = New BasicDecimal_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ZERO_BIGDECIMAL = New BasicDecimal.jinit_BasicDecimal(0)
    End Method
    

    Function createBigDecimal:BasicDecimal(bigDecimal:BasicDecimal)
        Return New BasicDecimal.jinit_BasicDecimal(bigDecimal.getUnscaled())
    End Function
End Type

