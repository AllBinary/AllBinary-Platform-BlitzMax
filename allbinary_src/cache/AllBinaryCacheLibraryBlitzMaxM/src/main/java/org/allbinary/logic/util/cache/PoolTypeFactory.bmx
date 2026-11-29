' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses PoolType CacheTypeFactory

Type PoolTypeFactory Extends JObject
    Field VECTOR_POOL:PoolType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PoolTypeFactory()
        Self.VECTOR_POOL = New PoolType.jinit_PoolType(CacheTypeFactory_S.getInstance().NO_CACHE)
    End Method

    Method jinit_PoolTypeFactory:PoolTypeFactory()
        Self.jfields_PoolTypeFactory()
        Return Self
    End Method
End Type

Type PoolTypeFactory_S
    Global jinst:PoolTypeFactory_S
    Field instance:PoolTypeFactory

    Function jc:PoolTypeFactory_S()
        If jinst = Null Then
            jinst = New PoolTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PoolTypeFactory.jinit_PoolTypeFactory()
    End Method
    

    Function getInstance:PoolTypeFactory()
        Return PoolTypeFactory_S.jc().instance
    End Function
End Type

