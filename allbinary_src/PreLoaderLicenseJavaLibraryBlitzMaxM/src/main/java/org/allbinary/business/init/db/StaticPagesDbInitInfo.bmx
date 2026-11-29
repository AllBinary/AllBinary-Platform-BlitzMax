' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DbInitInfo

Type StaticPagesDbInitInfo Extends DbInitInfo
    

    Method jinit_StaticPagesDbInitInfo:StaticPagesDbInitInfo()
        Self.jinit_DbInitInfo(StaticPagesDbInitInfo_S.jc().INITFILE, True)
        Return Self
    End Method
    

    Method jinit_StaticPagesDbInitInfo:StaticPagesDbInitInfo(read:Int)
        Self.jinit_DbInitInfo(StaticPagesDbInitInfo_S.jc().INITFILE, read)
        Return Self
    End Method
End Type

Type StaticPagesDbInitInfo_S
    Global jinst:StaticPagesDbInitInfo_S
    Field INITFILE:String

    Function jc:StaticPagesDbInitInfo_S()
        If jinst = Null Then
            jinst = New StaticPagesDbInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INITFILE = "staticpagesbinitdata.dat"
    End Method
End Type

