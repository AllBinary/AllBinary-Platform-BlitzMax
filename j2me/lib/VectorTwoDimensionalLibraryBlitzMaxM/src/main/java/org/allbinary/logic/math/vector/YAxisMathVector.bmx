' Generated Code Do Not Modify
' package org.allbinary.logic.math.vector
' juses MathVector BasicDecimal YAxisMathVectorUtil

Type YAxisMathVector Extends MathVector
    

    Method jinit_YAxisMathVector:YAxisMathVector(magnitudeBasicDecimal:BasicDecimal, direction:Int)
        Self.jinit_MathVector(magnitudeBasicDecimal, direction)
        Self.calculate()
        Return Self
    End Method
    

    Method getResult:BasicDecimal()
        Return Self.resultBasicDecimal
    End Method
    

    Method calculate()
        Local result:Long = YAxisMathVectorUtil_S.calculate(Self.getMagnitude().getUnscaled(), Self.getDirection())
        Self.resultBasicDecimal = New BasicDecimal.jinit_BasicDecimal(result)
    End Method
End Type

Type YAxisMathVector_S
    Global jinst:YAxisMathVector_S

    Function jc:YAxisMathVector_S()
        If jinst = Null Then
            jinst = New YAxisMathVector_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

