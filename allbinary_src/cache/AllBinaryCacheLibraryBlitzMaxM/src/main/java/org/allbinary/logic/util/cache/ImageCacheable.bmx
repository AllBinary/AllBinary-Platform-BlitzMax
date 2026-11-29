' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses StringUtil

Type ImageCacheable Extends JObject
    Field name_ImageCacheable:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCacheable()
        Self.name_ImageCacheable = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_ImageCacheable:ImageCacheable(name:String, anyType:Object)
        Self.jfields_ImageCacheable()
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.name_ImageCacheable
    End Method
    

    Method toString:String()
        Return Self.name_ImageCacheable
    End Method
End Type

Type ImageCacheable_S
    Global jinst:ImageCacheable_S

    Function jc:ImageCacheable_S()
        If jinst = Null Then
            jinst = New ImageCacheable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

