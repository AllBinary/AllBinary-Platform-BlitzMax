' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LockedUtilInterface LockableFeature

Type LockedUtil Extends JObject Implements LockedUtilInterface

    Method jinit_LockedUtil:LockedUtil()
        Return Self
    End Method
    

    Method isLocked:Int()
        Return False
    End Method
    

    Method isLockedFeature:Int(lockableFeatrue:LockableFeature)
        Return False
    End Method
End Type

Type LockedUtil_S
    Global jinst:LockedUtil_S
    Field instance:LockedUtil

    Function jc:LockedUtil_S()
        If jinst = Null Then
            jinst = New LockedUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LockedUtil.jinit_LockedUtil()
    End Method
    

    Function getInstance:LockedUtil()
        Return LockedUtil_S.jc().instance
    End Function
End Type

