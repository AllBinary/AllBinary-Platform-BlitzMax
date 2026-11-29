' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses

Type NameSpaceRequestParamData Extends JObject
    

    Method jinit_NameSpaceRequestParamData:NameSpaceRequestParamData()
        Return Self
    End Method
End Type

Type NameSpaceRequestParamData_S
    Global jinst:NameSpaceRequestParamData_S
    Field NAME:String
    Field VALUE:String
    Field PROPERTIES:String
    Field SEP:String
    Field PROPERTIESSEPARATOR:String
    Field DOCUMENT:String

    Function jc:NameSpaceRequestParamData_S()
        If jinst = Null Then
            jinst = New NameSpaceRequestParamData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "NAMESPACE_REQUESTDATA_NAME"
        Self.VALUE = "INPUT_VALUE"
        Self.PROPERTIES = "_PROPERTIES_"
        Self.SEP = "_DOT_"
        Self.PROPERTIESSEPARATOR = "_PROPDOT_"
        Self.DOCUMENT = "NAMESPACE_REQUESTDATA_DOCUMENT"
    End Method
End Type

