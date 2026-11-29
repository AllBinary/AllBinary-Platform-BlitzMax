' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses

Type MultipartRequestParamsData Extends JObject
    

    Method jinit_MultipartRequestParamsData:MultipartRequestParamsData()
        Return Self
    End Method
End Type

Type MultipartRequestParamsData_S
    Global jinst:MultipartRequestParamsData_S
    Field HASHMAP:String

    Function jc:MultipartRequestParamsData_S()
        If jinst = Null Then
            jinst = New MultipartRequestParamsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.HASHMAP = "MULTIPART_REQUEST_HASHMAP"
    End Method
End Type

