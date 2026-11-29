' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DbInitInfo

Type UserDbInitInfo Extends DbInitInfo
    

    Method jinit_UserDbInitInfo:UserDbInitInfo()
        Self.jinit_DbInitInfo(UserDbInitInfo_S.jc().INITFILE, True)
        Return Self
    End Method
    

    Method jinit_UserDbInitInfo:UserDbInitInfo(read:Int)
        Self.jinit_DbInitInfo(UserDbInitInfo_S.jc().INITFILE, read)
        Return Self
    End Method
End Type

Type UserDbInitInfo_S
    Global jinst:UserDbInitInfo_S
    Field INITFILE:String

    Function jc:UserDbInitInfo_S()
        If jinst = Null Then
            jinst = New UserDbInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INITFILE = "userdbinitdata.dat"
    End Method
End Type

