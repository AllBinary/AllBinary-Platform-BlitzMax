' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses

Type RequestData Extends JObject
    

    Method jinit_RequestData:RequestData()
        Return Self
    End Method
End Type

Type RequestData_S
    Global jinst:RequestData_S
    Field REQUEST:String
    Field PARAMETER:String
    Field VIEWS:String
    Field VISITORS:String

    Function jc:RequestData_S()
        If jinst = Null Then
            jinst = New RequestData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.REQUEST = "REQUESTDATA_REQUEST"
        Self.PARAMETER = "REQUESTDATA_PARAMETER"
        Self.VIEWS = "REQUESTDATA_VIEWS"
        Self.VISITORS = "REQUESTDATA_VISITORS"
    End Method
End Type

