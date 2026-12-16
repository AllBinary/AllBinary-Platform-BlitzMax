' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CacheType StringUtil

Type CacheTypeFactory Extends JObject
    Field NO_CACHE:CacheType
    Field CACHE:CacheType
    Field SET_t:CacheType
    Field CACHE_VECTOR:CacheType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CacheTypeFactory()
        Self.NO_CACHE = New CacheType.jinit_CacheType(StringUtil_S.getInstance().EMPTY_STRING, StringUtil_S.getInstance().EMPTY_STRING)
        Self.CACHE = New CacheType.jinit_CacheType(StringUtil_S.getInstance().EMPTY_STRING, StringUtil_S.getInstance().EMPTY_STRING)
        Self.SET_t = New CacheType.jinit_CacheType(StringUtil_S.getInstance().EMPTY_STRING, "Set")
        Self.CACHE_VECTOR = New CacheType.jinit_CacheType(StringUtil_S.getInstance().EMPTY_STRING, StringUtil_S.getInstance().EMPTY_STRING)
    End Method

    Method jinit_CacheTypeFactory:CacheTypeFactory()
        Self.jfields_CacheTypeFactory()
        Return Self
    End Method
End Type

Type CacheTypeFactory_S
    Global jinst:CacheTypeFactory_S
    Field instance:CacheTypeFactory

    Function jc:CacheTypeFactory_S()
        If jinst = Null Then
            jinst = New CacheTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CacheTypeFactory.jinit_CacheTypeFactory()
    End Method
    

    Function getInstance:CacheTypeFactory()
        Return CacheTypeFactory_S.jc().instance
    End Function
End Type

