' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses

Type AbeHttpRequestInfoData Extends JObject
    Field HTTP_USER_AGENT:String
    Field REMOTE_ADDRESS:String
    Field REMOTE_HOST:String
    Field REMOTE_HOST_BY_ADDRESS:String
    Field REMOTE_PORT:String
    Field REQUEST_FILE_PATH:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbeHttpRequestInfoData()
        Self.HTTP_USER_AGENT = "HTTP_USER_AGENT"
        Self.REMOTE_ADDRESS = "REMOTE_ADDRESS"
        Self.REMOTE_HOST = "REMOTE_HOST"
        Self.REMOTE_HOST_BY_ADDRESS = "REMOTE_HOST_BY_ADDRESS"
        Self.REMOTE_PORT = "REMOTE_PORT"
        Self.REQUEST_FILE_PATH = "REQUEST_FILE_PATH"
    End Method
    

    Method jinit_AbeHttpRequestInfoData:AbeHttpRequestInfoData()
        Self.jfields_AbeHttpRequestInfoData()
        Return Self
    End Method
End Type

Type AbeHttpRequestInfoData_S
    Global jinst:AbeHttpRequestInfoData_S
    Field instance:AbeHttpRequestInfoData

    Function jc:AbeHttpRequestInfoData_S()
        If jinst = Null Then
            jinst = New AbeHttpRequestInfoData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbeHttpRequestInfoData.jinit_AbeHttpRequestInfoData()
    End Method
    

    Function getInstance:AbeHttpRequestInfoData()
        Return AbeHttpRequestInfoData_S.jc().instance
    End Function
End Type

