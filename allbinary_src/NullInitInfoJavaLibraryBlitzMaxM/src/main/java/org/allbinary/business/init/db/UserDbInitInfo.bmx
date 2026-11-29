' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DbInitInfo

Type UserDbInitInfo Extends DbInitInfo
    

    Method jinit_UserDbInitInfo:UserDbInitInfo()
        Self.jinit_DbInitInfo("", False)
        Return Self
    End Method
    

    Method jinit_UserDbInitInfo:UserDbInitInfo(read:Int)
        Self.jinit_DbInitInfo("", False)
        Return Self
    End Method
End Type

Type UserDbInitInfo_S
    Global jinst:UserDbInitInfo_S

    Function jc:UserDbInitInfo_S()
        If jinst = Null Then
            jinst = New UserDbInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

