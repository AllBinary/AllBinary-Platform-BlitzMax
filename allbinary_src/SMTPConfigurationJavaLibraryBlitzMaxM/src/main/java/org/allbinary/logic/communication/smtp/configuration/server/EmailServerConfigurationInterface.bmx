' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.server
' juses

Interface EmailServerConfigurationInterface
    Method setSmtpServer(value:String)
    Method getSmtpServer:String()
    Method getAccountName:String()
    Method setAccountName(accountName:String)
    Method getPassword:String()
    Method setPassword(password:String)
    Method log()
End Interface

Type EmailServerConfigurationInterface_S
    Global jinst:EmailServerConfigurationInterface_S

    Function jc:EmailServerConfigurationInterface_S()
        If jinst = Null Then
            jinst = New EmailServerConfigurationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

