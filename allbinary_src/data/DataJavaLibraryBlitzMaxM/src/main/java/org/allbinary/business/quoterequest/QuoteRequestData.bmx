' Generated Code Do Not Modify
' package org.allbinary.business.quoterequest
' juses

Type QuoteRequestData Extends JObject
    Field ID:String
    Field PROJECT_INFO:String
    Field CUSTOMER_COMMENTS:String
    Field BUDGET:String
    Field TIMEFRAME:String
    Field COMMENTS:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_QuoteRequestData()
        Self.ID = "QUOTEREQUEST_ID"
        Self.PROJECT_INFO = "QUOTEREQUEST_PROJECT_INFO"
        Self.CUSTOMER_COMMENTS = "QUOTEREQUEST_CUSTOMER_COMMENTS"
        Self.BUDGET = "QUOTEREQUEST_BUDGET"
        Self.TIMEFRAME = "QUOTEREQUEST_TIMEFRAME"
        Self.COMMENTS = "QUOTEREQUEST_COMMENTS"
    End Method
    

    Method jinit_QuoteRequestData:QuoteRequestData()
        Self.jfields_QuoteRequestData()
        Return Self
    End Method
End Type

Type QuoteRequestData_S
    Global jinst:QuoteRequestData_S
    Field instance:QuoteRequestData

    Function jc:QuoteRequestData_S()
        If jinst = Null Then
            jinst = New QuoteRequestData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New QuoteRequestData.jinit_QuoteRequestData()
    End Method
    

    Function getInstance:QuoteRequestData()
        Return QuoteRequestData_S.jc().instance
    End Function
End Type

