' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.file.upload
' juses AbFile AbPath Exception

Type HttpFilePermissionsUtil Extends JObject

    Method jinit_HttpFilePermissionsUtil:HttpFilePermissionsUtil()
        Return Self
    End Method
    

    Method create(path:AbPath)
        Local file:AbFile = AbFile_S.createAbFileFromAbPath(path)
        If (Not file.isFile()) Then
            file.createNewFile()
        End If
    End Method
End Type

Type HttpFilePermissionsUtil_S
    Global jinst:HttpFilePermissionsUtil_S
    Field instance:HttpFilePermissionsUtil

    Function jc:HttpFilePermissionsUtil_S()
        If jinst = Null Then
            jinst = New HttpFilePermissionsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HttpFilePermissionsUtil.jinit_HttpFilePermissionsUtil()
    End Method
    

    Function getInstance:HttpFilePermissionsUtil()
        Return HttpFilePermissionsUtil_S.jc().instance
    End Function
End Type

