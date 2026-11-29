' Generated Code Do Not Modify
' package org.allbinary
' juses InterruptedException JSystem

Type TsUtil Extends JObject

    Method jinit_TsUtil:TsUtil()
        Return Self
    End Method
    

    Method hashCode:Int(anyType:Object)
        Return JR.hashCode(anyType)
    End Method
    

    Method waitFor(any_l:Object, timeoutMillis:Long)
        Local anyType:Object = any_l
        JR.wait(anyType, timeoutMillis)
    End Method
    

    Method getRecord:Int[](anyType:Object, recordId:Int)
        Return New Int[0]
    End Method
    

    Method compareTo:Int(a:String, b:String)
        Return (a).Compare(b)
    End Method
    

    Method equalIgnoreCase:Int(a:String, b:String)
        Return ((a).ToLower() = (b).ToLower())
    End Method
    

    Method equalsNotstring:Int(anyType:Object, object2:Object)
        Return anyType.equals(object2)
    End Method
    

    Method toNumberFromChar:Int(value:Int)
        Return value
    End Method
    

    Method toNumber:Int(value:Int)
        Return value
    End Method
    

    Method getByteArray:Int[](string__l:String)
        Return JR.string_getBytes(string__l)
    End Method
    

    Method isItemListener:Int(owner:Object)
        Return False
    End Method
    

    Method printAvailableMethods(anyType:Object)
    End Method
    

    Method gc()
        JSystem_S.gc()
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

