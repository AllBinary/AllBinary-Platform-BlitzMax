' Generated Code Do Not Modify
' package org.allbinary.logic.math.vector
' juses MathVectorInterface BasicDecimal

Type MathVector Extends JObject Implements MathVectorInterface
    Field magnitudeBasicDecimal_MathVector:BasicDecimal
    Field direction_MathVector:Int
    Field resultBasicDecimal:BasicDecimal
    

    Method jinit_MathVector:MathVector(magnitudeBasicDecimal:BasicDecimal, direction:Int)
        Self.magnitudeBasicDecimal_MathVector = magnitudeBasicDecimal
        Self.direction_MathVector = direction
        Return Self
    End Method
    

    Method getMagnitude:BasicDecimal()
        Return Self.magnitudeBasicDecimal_MathVector
    End Method
    

    Method getDirection:Int()
        Return Self.direction_MathVector
    End Method
    

    Method getResult:BasicDecimal()
        Return Self.resultBasicDecimal
    End Method
End Type

Type MathVector_S
    Global jinst:MathVector_S

    Function jc:MathVector_S()
        If jinst = Null Then
            jinst = New MathVector_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

