' Generated Code Do Not Modify
' package org.allbinary.animation
' juses

Type FixedPoint Extends JObject
    Field ONE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FixedPoint()
        Self.ONE = 1 Shl 16
    End Method

    Method jinit_FixedPoint:FixedPoint()
        Self.jfields_FixedPoint()
        Return Self
    End Method
    

    Method toFixed:Int(val:Double)
        Return JR.d2i((val * 65536.0:Double))
    End Method
    

    Method toFixed:Int(val:Float)
        Return JR.d2i((val * 65536.0:Float))
    End Method
    

    Method mul:Int(a:Int, b:Int)
        Return Int(((Long(a) * Long(b)) Sar 16))
    End Method
    

    Method div:Int(a:Int, b:Int)
        Return Int((((Long(a)) Shl 16) / JR.nzL(Long(b))))
    End Method
    

    Method toInt:Int(fixed:Int)
        Return (fixed Sar 16)
    End Method
End Type

Type FixedPoint_S
    Global jinst:FixedPoint_S
    Field instance:FixedPoint

    Function jc:FixedPoint_S()
        If jinst = Null Then
            jinst = New FixedPoint_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FixedPoint.jinit_FixedPoint()
    End Method
    

    Function getInstance:FixedPoint()
        Return FixedPoint_S.jc().instance
    End Function
End Type

