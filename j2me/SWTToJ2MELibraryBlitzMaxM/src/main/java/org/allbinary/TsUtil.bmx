' Generated Code Do Not Modify
' package org.allbinary
' juses JDouble JFloat InterruptedException RecordStore NullUtil RecordStoreNotOpenException InvalidRecordIDException RecordStoreException ClassLoader Form Displayable JSystem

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
    

    Method getRecord:Int[](anyType:Object, recordId:Int)
        Local recordStore_l:RecordStore = RecordStore(anyType)
        Local data:Int[]
        If 1 Then
            data = New Int[recordStore_l.getRecordSize(recordId)]
            recordStore_l.getRecord(recordId, data, 0)
        End If
        Return Int[](JR.iifO(data.Length < 1, NullUtil_S.getInstance().NULL_BYTE_ARRAY, data))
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
    

    Method getClassClassLoader:ClassLoader(anyType:Object)
        Return ClassLoader_S.getSystemClassLoader()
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
    

    Method isItemListener:Int(owner:Displayable)
        If (Form(owner) <> Null) Then
            Return True
        Else
            Return False
        End If
        Return False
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

