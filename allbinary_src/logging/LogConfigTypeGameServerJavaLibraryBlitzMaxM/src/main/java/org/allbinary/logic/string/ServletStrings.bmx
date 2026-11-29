' Generated Code Do Not Modify
' package org.allbinary.logic.string
' juses

Type ServletStrings Extends JObject
    Field DOPOST:String
    Field DOGET:String
    Field REQUEST_EXCEPTION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ServletStrings()
        Self.DOPOST = "doPost"
        Self.DOGET = "doGet"
        Self.REQUEST_EXCEPTION = "Request Failed"
    End Method

    Method jinit_ServletStrings:ServletStrings()
        Self.jfields_ServletStrings()
        Return Self
    End Method
End Type

Type ServletStrings_S
    Global jinst:ServletStrings_S
    Field instance:ServletStrings

    Function jc:ServletStrings_S()
        If jinst = Null Then
            jinst = New ServletStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ServletStrings.jinit_ServletStrings()
    End Method
    

    Function getInstance:ServletStrings()
        Return ServletStrings_S.jc().instance
    End Function
End Type

