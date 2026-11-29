' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses LockableFeature

Interface LockedUtilInterface
    Method isLocked:Int()
    Method isLockedFeature:Int(lockableFeatrue:LockableFeature)
End Interface

Type LockedUtilInterface_S
    Global jinst:LockedUtilInterface_S

    Function jc:LockedUtilInterface_S()
        If jinst = Null Then
            jinst = New LockedUtilInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

