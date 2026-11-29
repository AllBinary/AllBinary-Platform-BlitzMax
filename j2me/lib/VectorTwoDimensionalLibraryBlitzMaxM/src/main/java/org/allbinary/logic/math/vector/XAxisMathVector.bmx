' Generated Code Do Not Modify
' package org.allbinary.logic.math.vector
' juses MathVector BasicDecimal YAxisMathVectorUtil

Type XAxisMathVector Extends MathVector
    

    Method jinit_XAxisMathVector:XAxisMathVector(magnitudeBasicDecimal:BasicDecimal, direction:Int)
        Self.jinit_MathVector(magnitudeBasicDecimal, direction)
        Self.calculate()
        Return Self
    End Method
    

    Method calculate()
        Local result:Long = YAxisMathVectorUtil_S.calculate(Self.getMagnitude().getUnscaled(), Self.getDirection())
        Self.resultBasicDecimal = New BasicDecimal.jinit_BasicDecimal(result)
    End Method
End Type

Type XAxisMathVector_S
    Global jinst:XAxisMathVector_S

    Function jc:XAxisMathVector_S()
        If jinst = Null Then
            jinst = New XAxisMathVector_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

