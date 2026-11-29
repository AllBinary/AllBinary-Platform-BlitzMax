' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DbInitInfo

Type HistoryDbInitInfo Extends DbInitInfo
    

    Method jinit_HistoryDbInitInfo:HistoryDbInitInfo()
        Self.jinit_DbInitInfo(HistoryDbInitInfo_S.jc().INITFILE, True)
        Return Self
    End Method
    

    Method jinit_HistoryDbInitInfo:HistoryDbInitInfo(read:Int)
        Self.jinit_DbInitInfo(HistoryDbInitInfo_S.jc().INITFILE, read)
        Return Self
    End Method
End Type

Type HistoryDbInitInfo_S
    Global jinst:HistoryDbInitInfo_S
    Field INITFILE:String

    Function jc:HistoryDbInitInfo_S()
        If jinst = Null Then
            jinst = New HistoryDbInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INITFILE = "historydbinitdata.dat"
    End Method
End Type

