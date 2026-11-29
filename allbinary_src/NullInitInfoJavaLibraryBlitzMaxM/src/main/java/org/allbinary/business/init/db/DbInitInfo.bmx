' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DbConnectionInfo PreLogUtil Exception

Type DbInitInfo Extends DbConnectionInfo
    

    Method jinit_DbInitInfo:DbInitInfo(initFileName:String, read:Int)
        Self.jinit_DbConnectionInfo()
        Return Self
    End Method
    

    Method getUrl:String()
        Local url:String = Super.getUrl()
        PreLogUtil_S.put("Url: " + url, Self, "getUrl")
        Return url
    End Method
    

    Method write()
    End Method
    

    Method load()
    End Method
    

    Method setHasRead(value:Int)
    End Method
End Type

Type DbInitInfo_S
    Global jinst:DbInitInfo_S

    Function jc:DbInitInfo_S()
        If jinst = Null Then
            jinst = New DbInitInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

