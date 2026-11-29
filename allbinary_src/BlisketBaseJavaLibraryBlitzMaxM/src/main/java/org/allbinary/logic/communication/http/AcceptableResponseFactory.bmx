' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http
' juses AcceptableResponse

Type AcceptableResponseFactory Extends JObject
    Field HTML:AcceptableResponse
    Field WML:AcceptableResponse
    Field VXML:AcceptableResponse

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AcceptableResponseFactory()
        Self.HTML = New AcceptableResponse.jinit_AcceptableResponse("text/html", "html", 0)
        Self.WML = New AcceptableResponse.jinit_AcceptableResponse("text/wml", "wml", 1)
        Self.VXML = New AcceptableResponse.jinit_AcceptableResponse("text/vxml", "vxml", 2)
    End Method

    Method jinit_AcceptableResponseFactory:AcceptableResponseFactory()
        Self.jfields_AcceptableResponseFactory()
        Return Self
    End Method
End Type

Type AcceptableResponseFactory_S
    Global jinst:AcceptableResponseFactory_S
    Field instance:AcceptableResponseFactory

    Function jc:AcceptableResponseFactory_S()
        If jinst = Null Then
            jinst = New AcceptableResponseFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AcceptableResponseFactory.jinit_AcceptableResponseFactory()
    End Method
    

    Function getInstance:AcceptableResponseFactory()
        Return AcceptableResponseFactory_S.jc().instance
    End Function
End Type

