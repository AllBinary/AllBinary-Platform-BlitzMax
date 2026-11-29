' Generated Code Do Not Modify
' package org.allbinary.math
' juses MathUtil

Type DistanceUtil Extends JObject
    Field mathUtil_DistanceUtil_t:MathUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DistanceUtil()
        Self.mathUtil_DistanceUtil_t = MathUtil_S.getInstance()
    End Method

    Method jinit_DistanceUtil:DistanceUtil()
        Self.jfields_DistanceUtil()
        Return Self
    End Method
    

    Method getDistance:Int(x1:Int, y1:Int, x2:Int, y2:Int)
        Local dx:Int = x1 - x2
        Local dy:Int = y1 - y2
        Return Self.mathUtil_DistanceUtil_t.sqrt((dx * dx) + (dy * dy))
    End Method
End Type

Type DistanceUtil_S
    Global jinst:DistanceUtil_S
    Field instance:DistanceUtil

    Function jc:DistanceUtil_S()
        If jinst = Null Then
            jinst = New DistanceUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DistanceUtil.jinit_DistanceUtil()
    End Method
    

    Function getInstance:DistanceUtil()
        Return DistanceUtil_S.jc().instance
    End Function
End Type

