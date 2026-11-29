' Generated Code Do Not Modify
' package org.allbinary.logic.communication.ftp.configuration
' juses FtpConfigurationInterface FtpConfigurationData HashMap

Type FtpConfiguration Extends JObject Implements FtpConfigurationInterface
    Field ftpServer_FtpConfiguration:String
    Field ftpPath_FtpConfiguration:String
    Field ftpUserName_FtpConfiguration:String
    Field ftpPassword_FtpConfiguration:String
    

    Method jinit_FtpConfiguration:FtpConfiguration()
        Return Self
    End Method
    

    Method jinit_FtpConfiguration:FtpConfiguration(hashMap_l:HashMap)
        Self.ftpServer_FtpConfiguration = String(hashMap_l.get(FtpConfigurationData_S.jc().SERVER))
        Self.ftpPath_FtpConfiguration = String(hashMap_l.get(FtpConfigurationData_S.jc().PATH))
        Self.ftpUserName_FtpConfiguration = String(hashMap_l.get(FtpConfigurationData_S.jc().USERNAME))
        Self.ftpPassword_FtpConfiguration = String(hashMap_l.get(FtpConfigurationData_S.jc().PASSWORD))
        Return Self
    End Method
    

    Method getServer:String()
        Return Self.ftpServer_FtpConfiguration
    End Method
    

    Method getPath:String()
        Return Self.ftpPath_FtpConfiguration
    End Method
    

    Method getUserName:String()
        Return Self.ftpUserName_FtpConfiguration
    End Method
    

    Method getPassword:String()
        Return Self.ftpPassword_FtpConfiguration
    End Method
    

    Method setServer(value:String)
        Self.ftpServer_FtpConfiguration = value
    End Method
    

    Method setPath(value:String)
        Self.ftpPath_FtpConfiguration = value
    End Method
    

    Method setUserName(value:String)
        Self.ftpUserName_FtpConfiguration = value
    End Method
    

    Method setPassword(value:String)
        Self.ftpPassword_FtpConfiguration = value
    End Method
End Type

Type FtpConfiguration_S
    Global jinst:FtpConfiguration_S

    Function jc:FtpConfiguration_S()
        If jinst = Null Then
            jinst = New FtpConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

