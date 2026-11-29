' Generated Code Do Not Modify
' package org.allbinary.logic
' juses JSystem

Type ABSystemWrapper Extends JObject

    Method jinit_ABSystemWrapper:ABSystemWrapper()
        Return Self
    End Method
    

    Method arraycopy(src:Object, srcPos:Int, dest:Object, destPos:Int, length:Int)
        JSystem_S.arraycopy(src, srcPos, dest, destPos, length)
    End Method
    

    Method currentTimeMillis:Long()
        Return JSystem_S.currentTimeMillis()
    End Method
End Type

Type ABSystemWrapper_S
    Global jinst:ABSystemWrapper_S
    Field instance:ABSystemWrapper

    Function jc:ABSystemWrapper_S()
        If jinst = Null Then
            jinst = New ABSystemWrapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ABSystemWrapper.jinit_ABSystemWrapper()
    End Method
    

    Function getInstance:ABSystemWrapper()
        Return ABSystemWrapper_S.jc().instance
    End Function
End Type

