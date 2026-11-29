' Generated Code Do Not Modify
' package org.allbinary.logic.communication.ftp.configuration
' juses

Interface FtpConfigurationInterface
    Method getServer:String()
    Method getPath:String()
    Method getUserName:String()
    Method getPassword:String()
    Method setServer(value:String)
    Method setPath(value:String)
    Method setUserName(value:String)
    Method setPassword(value:String)
End Interface

Type FtpConfigurationInterface_S
    Global jinst:FtpConfigurationInterface_S

    Function jc:FtpConfigurationInterface_S()
        If jinst = Null Then
            jinst = New FtpConfigurationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

