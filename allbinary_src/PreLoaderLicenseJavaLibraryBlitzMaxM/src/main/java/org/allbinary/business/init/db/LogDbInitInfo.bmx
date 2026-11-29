' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DbInitInfo

Type LogDbInitInfo Extends DbInitInfo
    

    Method jinit_LogDbInitInfo:LogDbInitInfo()
        Self.jinit_DbInitInfo(LogDbInitInfo_S.jc().INITFILE, True)
        Return Self
    End Method
    

    Method jinit_LogDbInitInfo:LogDbInitInfo(read:Int)
        Self.jinit_DbInitInfo(LogDbInitInfo_S.jc().INITFILE, read)
        Return Self
    End Method
End Type

Type LogDbInitInfo_S
    Global jinst:LogDbInitInfo_S
    Field INITFILE:String

    Function jc:LogDbInitInfo_S()
        If jinst = Null Then
            jinst = New LogDbInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INITFILE = "logdbinitdata.dat"
    End Method
End Type

