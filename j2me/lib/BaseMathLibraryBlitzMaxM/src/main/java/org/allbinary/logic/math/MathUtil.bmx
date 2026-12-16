' Generated Code Do Not Modify
' package org.allbinary.logic.math
' juses

Type MathUtil Extends JObject
    Field ACCURACY_MathUtil:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MathUtil()
        Self.ACCURACY_MathUtil = 100
    End Method

    Method jinit_MathUtil:MathUtil()
        Self.jfields_MathUtil()
        Return Self
    End Method
    

    Method getTotalDigits:Int(digits:Int)
        Local total:Int = 0
        #jl1
        While digits > 0
            digits = digits / 10
            total :+ 1
        Wend
        Return total
    End Method
    

    Method sqrt:Int(value:Int)
        If value <= 1 Then
            Return value
        End If
        Local accumulated:Int = value Sar 1
        Local result:Int = (accumulated + (value / JR.nzI(accumulated))) Sar 1
        #jl2
        Repeat
            accumulated = result
            result = (accumulated + (value / JR.nzI(accumulated))) Sar 1
        Until Not (accumulated > result)
        Return accumulated
    End Method
    

    Method sqrtd:Double(x:Int)
        If x = 0 Then
            Return Double(0.0:Float)
        End If
        If x < 0 Then
            Return Double(-1.0:Float)
        End If
        Local result:Double = Double(x)
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < Self.ACCURACY_MathUtil
            result = (result + (Double(x) / result)) / 2.0:Double
                index :+ 1
            Wend
        End If
        Return result
    End Method
    

    Method abs:Int(value:Int)
        Return JR.iifI((value < 0), -value, value)
    End Method
    

    Method abslong:Long(value:Long)
        Return JR.iifL((value < 0:Long), -value, value)
    End Method
    

    Method min:Int(value:Int, value2:Int)
        Return JR.iifI((value <= value2), value, value2)
    End Method
    

    Method max:Int(value:Int, value2:Int)
        Return JR.iifI((value >= value2), value, value2)
    End Method
End Type

Type MathUtil_S
    Global jinst:MathUtil_S
    Field instance:MathUtil

    Function jc:MathUtil_S()
        If jinst = Null Then
            jinst = New MathUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MathUtil.jinit_MathUtil()
    End Method
    

    Function getInstance:MathUtil()
        Return MathUtil_S.jc().instance
    End Function
End Type

