' Generated Code Do Not Modify
' package org.allbinary.business.init.db
' juses DatabaseConnectionInfoInterface StringMaker CommonSeps AbPathData

Type DbConnectionInfo Extends JObject Implements DatabaseConnectionInfoInterface
    Field jdbcDriver_DbConnectionInfo:String
    Field name_DbConnectionInfo:String
    Field userName_DbConnectionInfo:String
    Field password_DbConnectionInfo:String
    Field schema_DbConnectionInfo:String
    Field server_DbConnectionInfo:String
    Field port_DbConnectionInfo:String
    Field url_DbConnectionInfo:String
    Field host_DbConnectionInfo:String
    Field SCHEMA_SEP_DbConnectionInfo:String
    Field USER_NAME_KEY_DbConnectionInfo:String
    Field PASSWORD_KEY_DbConnectionInfo:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DbConnectionInfo()
        Self.SCHEMA_SEP_DbConnectionInfo = "://"
        Self.USER_NAME_KEY_DbConnectionInfo = "?user="
        Self.PASSWORD_KEY_DbConnectionInfo = "&password="
    End Method
    

    Method jinit_DbConnectionInfo:DbConnectionInfo()
        Self.jfields_DbConnectionInfo()
        Return Self
    End Method
    

    Method updateUrl()
        Self.updateHost()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.getHost())
        stringBuffer.append(Self.getName())
        stringBuffer.append(Self.getUserNameKey())
        stringBuffer.append(Self.getUserName())
        stringBuffer.append(Self.getPasswordKey())
        stringBuffer.append(Self.getPassword())
        Self.url_DbConnectionInfo = stringBuffer.toString()
    End Method
    

    Method getUrl:String()
        Return Self.url_DbConnectionInfo
    End Method
    

    Method getJdbcDriver:String()
        Return Self.jdbcDriver_DbConnectionInfo
    End Method
    

    Method getName:String()
        Return Self.name_DbConnectionInfo
    End Method
    

    Method getUserName:String()
        Return Self.userName_DbConnectionInfo
    End Method
    

    Method getPassword:String()
        Return Self.password_DbConnectionInfo
    End Method
    

    Method updateHost()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.getSchema())
        stringBuffer.append(Self.SCHEMA_SEP_DbConnectionInfo)
        stringBuffer.append(Self.getServer())
        If (Self.getPort() <> Null) And ((Self.getPort()).Length > 1) Then
            stringBuffer.append(CommonSeps_S.getInstance().COLON)
            stringBuffer.append(Self.getPort())
        End If
        stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
        Self.host_DbConnectionInfo = stringBuffer.toString()
    End Method
    

    Method getHost:String()
        Return Self.host_DbConnectionInfo
    End Method
    

    Method getSchema:String()
        Return Self.schema_DbConnectionInfo
    End Method
    

    Method getServer:String()
        Return Self.server_DbConnectionInfo
    End Method
    

    Method getPort:String()
        Return Self.port_DbConnectionInfo
    End Method
    

    Method setJdbcDriver(value:String)
        Self.jdbcDriver_DbConnectionInfo = value
    End Method
    

    Method setName(value:String)
        Self.name_DbConnectionInfo = value
        Self.updateUrl()
    End Method
    

    Method setUserName(value:String)
        Self.userName_DbConnectionInfo = value
        Self.updateUrl()
    End Method
    

    Method setPassword(value:String)
        Self.password_DbConnectionInfo = value
        Self.updateUrl()
    End Method
    

    Method setSchema(value:String)
        Self.schema_DbConnectionInfo = value
        Self.updateUrl()
    End Method
    

    Method setServer(value:String)
        Self.server_DbConnectionInfo = value
        Self.updateUrl()
    End Method
    

    Method setPort(value:String)
        Self.port_DbConnectionInfo = value
        Self.updateUrl()
    End Method
    

    Method getUserNameKey:String()
        Return Self.USER_NAME_KEY_DbConnectionInfo
    End Method
    

    Method getPasswordKey:String()
        Return Self.PASSWORD_KEY_DbConnectionInfo
    End Method
End Type

Type DbConnectionInfo_S
    Global jinst:DbConnectionInfo_S

    Function jc:DbConnectionInfo_S()
        If jinst = Null Then
            jinst = New DbConnectionInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

