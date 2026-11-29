' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.file.upload
' juses LogUtil CommonStrings AbFile BasicArrayListD BasicArrayList AbPath FileUploadData LogConfigTypes LogConfigTypeFactory BasicUserRoleFactory Exception

Type HttpFilePermissions Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field file_HttpFilePermissions:AbFile
    Field userRoles_HttpFilePermissions:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HttpFilePermissions()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.userRoles_HttpFilePermissions = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_HttpFilePermissions:HttpFilePermissions(fullPath:AbPath)
        Self.jfields_HttpFilePermissions()
        Self.file_HttpFilePermissions = AbFile_S.createAbFileFromAbPath(New AbPath.jinit_AbPath(fullPath.toFileSystemString(), FileUploadData_S.getInstance().FILE))
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
            Self.logUtil_t.putF("Loading Privileges: " + fullPath.toFileSystemString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        If Self.isFile() Then
            Self.userRoles_HttpFilePermissions.add(BasicUserRoleFactory_S.getInstance().ADMINISTRATOR)
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
            Self.logUtil_t.putF("User Roles: " + JR.str(Self.userRoles_HttpFilePermissions), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method isFile:Int()
        Return Self.file_HttpFilePermissions.isFile()
    End Method
    

    Method getUserRoles:BasicArrayList()
        Return Self.userRoles_HttpFilePermissions
    End Method
End Type

Type HttpFilePermissions_S
    Global jinst:HttpFilePermissions_S

    Function jc:HttpFilePermissions_S()
        If jinst = Null Then
            jinst = New HttpFilePermissions_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

