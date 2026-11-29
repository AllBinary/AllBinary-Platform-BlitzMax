' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses BasicArrayListD CacheableInterface StringUtil

Type BasicArrayListCacheable Extends BasicArrayListD Implements CacheableInterface

    Method jinit_BasicArrayListCacheable:BasicArrayListCacheable()
        Self.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method getKey:Object()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
End Type

Type BasicArrayListCacheable_S
    Global jinst:BasicArrayListCacheable_S

    Function jc:BasicArrayListCacheable_S()
        If jinst = Null Then
            jinst = New BasicArrayListCacheable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

