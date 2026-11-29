' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses AutomaticCacheInterface Set

Interface J2SECacheInterface Extends AutomaticCacheInterface
    Method keySet:Set()
End Interface

Type J2SECacheInterface_S
    Global jinst:J2SECacheInterface_S

    Function jc:J2SECacheInterface_S()
        If jinst = Null Then
            jinst = New J2SECacheInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

