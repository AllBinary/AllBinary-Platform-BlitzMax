' Generated Code Do Not Modify
' package org.allbinary.logic.communication.ftp.configuration
' juses

Type FtpConfigurationData Extends JObject
    

    Method jinit_FtpConfigurationData:FtpConfigurationData()
        Return Self
    End Method
End Type

Type FtpConfigurationData_S
    Global jinst:FtpConfigurationData_S
    Field NAME:String
    Field SERVER:String
    Field PATH:String
    Field USERNAME:String
    Field PASSWORD:String

    Function jc:FtpConfigurationData_S()
        If jinst = Null Then
            jinst = New FtpConfigurationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "FTP_NAME"
        Self.SERVER = "FTP_SERVER"
        Self.PATH = "FTP_PATH"
        Self.USERNAME = "FTP_USERNAME"
        Self.PASSWORD = "FTP_PASSWORD"
    End Method
End Type

