' Generated Code Do Not Modify
' package org.allbinary
' juses HashMap Map Set

Type J2SEUtil Extends JObject

    Method jinit_J2SEUtil:J2SEUtil()
        Return Self
    End Method
    

    Method getHashMapAsArray:Object[](hashMap_l:HashMap)
        Local objectArray:Object[] = Object[](hashMap_l.keySet().toArray())
        Return objectArray
    End Method
    

    Method getMapAsArray:Object[](map_l:Map)
        Local objectArray:Object[] = Object[](map_l.keySet().toArray())
        Return objectArray
    End Method
    

    Method getSetAsArray:Object[](set_l:Set)
        Local objectArray:Object[] = Object[](set_l.toArray())
        Return objectArray
    End Method
End Type

Type J2SEUtil_S
    Global jinst:J2SEUtil_S
    Field instance:J2SEUtil

    Function jc:J2SEUtil_S()
        If jinst = Null Then
            jinst = New J2SEUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New J2SEUtil.jinit_J2SEUtil()
    End Method
    

    Function getInstance:J2SEUtil()
        Return J2SEUtil_S.jc().instance
    End Function
End Type

