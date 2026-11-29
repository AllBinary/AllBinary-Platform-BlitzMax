' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request.session
' juses

Type WeblisketSessionData Extends JObject
    

    Method jinit_WeblisketSessionData:WeblisketSessionData()
        Return Self
    End Method
End Type

Type WeblisketSessionData_S
    Global jinst:WeblisketSessionData_S
    Field INVALIDATESESSION:String
    Field ATTEMPTS:String
    Field TIMEOUT:String
    Field REMOVABLEUSERNAME:String
    Field REMOVABLEPASSWORD:String
    Field REMOVABLENEWPASSWORD:String
    Field REMOVABLEREENTERNEWPASSWORD:String
    Field AUTHENTICATED:String

    Function jc:WeblisketSessionData_S()
        If jinst = Null Then
            jinst = New WeblisketSessionData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INVALIDATESESSION = "SESSION_INVALIDATE_SESSION"
        Self.ATTEMPTS = "SESSION_ATTEMPTS"
        Self.TIMEOUT = "SESSION_TIMEOUT"
        Self.REMOVABLEUSERNAME = "SESSION_REMOVABLE_USER_NAME"
        Self.REMOVABLEPASSWORD = "SESSION_REMOVABLE_PASSWORD"
        Self.REMOVABLENEWPASSWORD = "SESSION_REMOVABLE_NEW_PASSWORD"
        Self.REMOVABLEREENTERNEWPASSWORD = "SESSION_REMOVABLE_REENTER_NEW_PASSWORD"
        Self.AUTHENTICATED = "SESSION_AUTHENTICATED"
    End Method
End Type

