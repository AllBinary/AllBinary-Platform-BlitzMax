' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http
' juses CommonSeps

Type HttpData Extends JObject
    Field EQUALS:String
    Field PARAM_SEP:String
    Field URL_PARAM_SEP:String
    Field URL_LABEL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HttpData()
        Self.URL_LABEL = "Url: "
    End Method
    

    Method jinit_HttpData:HttpData()
        Self.jfields_HttpData()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Self.EQUALS = commonSeps_l.EQUALS
        Self.PARAM_SEP = commonSeps_l.AMPERSAND
        Self.URL_PARAM_SEP = commonSeps_l.QUESTION
        Return Self
    End Method
End Type

Type HttpData_S
    Global jinst:HttpData_S
    Field instance:HttpData

    Function jc:HttpData_S()
        If jinst = Null Then
            jinst = New HttpData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HttpData.jinit_HttpData()
    End Method
    

    Function getInstance:HttpData()
        Return HttpData_S.jc().instance
    End Function
End Type

