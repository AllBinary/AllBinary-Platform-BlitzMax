' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses StringMaker

Type CacheType Extends JObject
    Field vendor_CacheType:String
    Field type__CacheType:String
    

    Method jinit_CacheType:CacheType(vendor:String, type_:String)
        Self.vendor_CacheType = vendor
        Self.type__CacheType = type_
        Return Self
    End Method
    

    Method getVendor:String()
        Return Self.vendor_CacheType
    End Method
    

    Method getType:String()
        Return Self.type__CacheType
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("CacheType: Vendor: ")
        stringBuffer.append(Self.getVendor())
        stringBuffer.append(" Type: ")
        stringBuffer.append(Self.getType())
        Return stringBuffer.toString()
    End Method
End Type

Type CacheType_S
    Global jinst:CacheType_S

    Function jc:CacheType_S()
        If jinst = Null Then
            jinst = New CacheType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

