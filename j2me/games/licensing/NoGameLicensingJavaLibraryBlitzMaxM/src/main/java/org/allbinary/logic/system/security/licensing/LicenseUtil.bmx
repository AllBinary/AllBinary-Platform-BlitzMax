' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses CommandListener

Type LicenseUtil Extends JObject

    Method jinit_LicenseUtil:LicenseUtil()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method isRunning:Int()
        Return False
    End Method
    

    Method setRunning(running:Int)
    End Method
    

    Method shouldWait:Int(commandListener_l:CommandListener)
        Return Self.isRunning()
    End Method
End Type

Type LicenseUtil_S
    Global jinst:LicenseUtil_S
    Field instance:LicenseUtil

    Function jc:LicenseUtil_S()
        If jinst = Null Then
            jinst = New LicenseUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LicenseUtil.jinit_LicenseUtil()
    End Method
    

    Function getInstance:LicenseUtil()
        Return LicenseUtil_S.jc().instance
    End Function
End Type

