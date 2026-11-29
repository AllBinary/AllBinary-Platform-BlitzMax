' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses

Type InputOutputTypeData Extends JObject
    Field NAME:String
    Field FILE:String
    Field RESPONSE:String
    Field DB:String
    Field JSP:String
    Field JSP_FRAGMENT:String
    Field PHP:String
    Field ASP:String
    Field PL:String
    Field DEFAULT_:String
    Field DEFAULT_FRAGMENT:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputOutputTypeData()
        Self.NAME = "INPUT_OUTPUT_TYPE_NAME"
        Self.FILE = "INPUT_OUTPUT_TYPE_FILE"
        Self.RESPONSE = "INPUT_OUTPUT_TYPE_RESPONSE"
        Self.DB = "INPUT_OUTPUT_TYPE_DB"
        Self.JSP = "jsp"
        Self.JSP_FRAGMENT = "jspf"
        Self.PHP = "php"
        Self.ASP = "asp"
        Self.PL = "pl"
        Self.DEFAULT_ = Self.JSP
        Self.DEFAULT_FRAGMENT = Self.JSP_FRAGMENT
    End Method
    

    Method jinit_InputOutputTypeData:InputOutputTypeData()
        Self.jfields_InputOutputTypeData()
        Return Self
    End Method
End Type

Type InputOutputTypeData_S
    Global jinst:InputOutputTypeData_S
    Field instance:InputOutputTypeData

    Function jc:InputOutputTypeData_S()
        If jinst = Null Then
            jinst = New InputOutputTypeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InputOutputTypeData.jinit_InputOutputTypeData()
    End Method
    

    Function getInstance:InputOutputTypeData()
        Return InputOutputTypeData_S.jc().instance
    End Function
End Type

