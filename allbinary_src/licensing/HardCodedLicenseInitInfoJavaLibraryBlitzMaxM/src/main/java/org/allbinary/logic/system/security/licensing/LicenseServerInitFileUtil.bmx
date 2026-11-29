' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses

Type LicenseServerInitFileUtil Extends JObject

    Method jinit_LicenseServerInitFileUtil:LicenseServerInitFileUtil()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method write()
    End Method
End Type

Type LicenseServerInitFileUtil_S
    Global jinst:LicenseServerInitFileUtil_S

    Function jc:LicenseServerInitFileUtil_S()
        If jinst = Null Then
            jinst = New LicenseServerInitFileUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

