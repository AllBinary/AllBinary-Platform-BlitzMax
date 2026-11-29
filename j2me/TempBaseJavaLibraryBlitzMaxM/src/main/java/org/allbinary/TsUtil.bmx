' Generated Code Do Not Modify
' package org.allbinary
' juses JDouble JFloat InterruptedException

Type TsUtil Extends JObject

    Method jinit_TsUtil:TsUtil()
        Return Self
    End Method
    

    Method longBitsToDouble:Double(bits:Long)
        Return JDouble_S.longBitsToDouble(bits)
    End Method
    

    Method intBitsToFloat:Float(bits:Int)
        Return JFloat_S.intBitsToFloat(bits)
    End Method
    

    Method hashCode:Int(anyType:Object)
        Return JR.hashCode(anyType)
    End Method
    

    Method waitFor(any_l:Object, timeoutMillis:Long)
        Local anyType:Object = any_l
        JR.wait(anyType, timeoutMillis)
    End Method
    

    Method compareTo:Int(a:String, b:String)
        Return (a).Compare(b)
    End Method
End Type

Type TsUtil_S
    Global jinst:TsUtil_S
    Field instance:TsUtil

    Function jc:TsUtil_S()
        If jinst = Null Then
            jinst = New TsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TsUtil.jinit_TsUtil()
    End Method
    

    Function getInstance:TsUtil()
        Return TsUtil_S.jc().instance
    End Function
End Type

