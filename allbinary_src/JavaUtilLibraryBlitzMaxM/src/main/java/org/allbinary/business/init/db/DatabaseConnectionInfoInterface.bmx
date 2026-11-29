' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses

Interface DatabaseConnectionInfoInterface
    Method getUrl:String()
    Method getJdbcDriver:String()
    Method getName:String()
    Method getUserName:String()
    Method getPassword:String()
    Method getHost:String()
    Method getSchema:String()
    Method getServer:String()
    Method getPort:String()
    Method setJdbcDriver(value:String)
    Method setName(value:String)
    Method setUserName(value:String)
    Method setPassword(value:String)
    Method setSchema(value:String)
    Method setServer(value:String)
    Method setPort(value:String)
    Method getUserNameKey:String()
    Method getPasswordKey:String()
End Interface

Type DatabaseConnectionInfoInterface_S
    Global jinst:DatabaseConnectionInfoInterface_S

    Function jc:DatabaseConnectionInfoInterface_S()
        If jinst = Null Then
            jinst = New DatabaseConnectionInfoInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

