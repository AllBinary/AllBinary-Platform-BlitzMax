' Generated Code Do Not Modify
' package org.allbinary.logic.math.vector
' juses BasicDecimal

Interface MathVectorInterface
    Method getDirection:Int()
    Method getMagnitude:BasicDecimal()
    Method getResult:BasicDecimal()
End Interface

Type MathVectorInterface_S
    Global jinst:MathVectorInterface_S

    Function jc:MathVectorInterface_S()
        If jinst = Null Then
            jinst = New MathVectorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

