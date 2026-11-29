' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses JMath

Type J2SEMath Extends JObject

    Method jinit_J2SEMath:J2SEMath()
        Return Self
    End Method
    

    Method round:Int(value:Float)
        Return JMath_S.round(value)
    End Method
    

    Method abs:Float(value:Float)
        Return JR.iifF((value < 0.0:Float), -value, value)
    End Method
    

    Method absdouble:Double(value:Double)
        Return JR.iifD((value < 0.0:Double), -value, value)
    End Method
End Type

Type J2SEMath_S
    Global jinst:J2SEMath_S
    Field instance:J2SEMath

    Function jc:J2SEMath_S()
        If jinst = Null Then
            jinst = New J2SEMath_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New J2SEMath.jinit_J2SEMath()
    End Method
    

    Function getInstance:J2SEMath()
        Return J2SEMath_S.jc().instance
    End Function
End Type

