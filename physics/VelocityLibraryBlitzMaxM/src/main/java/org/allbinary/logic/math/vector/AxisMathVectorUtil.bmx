' Generated Code Do Not Modify
' package org.allbinary.logic.math.vector
' juses NoDecimalTrigTable

Type AxisMathVectorUtil Extends JObject
    Field noDecimalTrigTable_AxisMathVectorUtil_t:NoDecimalTrigTable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AxisMathVectorUtil()
        Self.noDecimalTrigTable_AxisMathVectorUtil_t = NoDecimalTrigTable_S.getInstance()
    End Method

    Method jinit_AxisMathVectorUtil:AxisMathVectorUtil()
        Self.jfields_AxisMathVectorUtil()
        Return Self
    End Method
    

    Method calculateX:Long(magnitude:Long, angle:Int)
        Return ((magnitude * Self.noDecimalTrigTable_AxisMathVectorUtil_t.cos(angle)) / 10:Long)
    End Method
    

    Method calculateY:Long(magnitude:Long, angle:Int)
        Return ((magnitude * Self.noDecimalTrigTable_AxisMathVectorUtil_t.sin(angle)) / 10:Long)
    End Method
    

    Method calculateZ:Long(magnitude:Long, otherAngle:Int)
        Return ((magnitude * Self.noDecimalTrigTable_AxisMathVectorUtil_t.sin(otherAngle)) / 10:Long)
    End Method
End Type

Type AxisMathVectorUtil_S
    Global jinst:AxisMathVectorUtil_S
    Field instance:AxisMathVectorUtil

    Function jc:AxisMathVectorUtil_S()
        If jinst = Null Then
            jinst = New AxisMathVectorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AxisMathVectorUtil.jinit_AxisMathVectorUtil()
    End Method
    

    Function getInstance:AxisMathVectorUtil()
        Return AxisMathVectorUtil_S.jc().instance
    End Function
End Type

