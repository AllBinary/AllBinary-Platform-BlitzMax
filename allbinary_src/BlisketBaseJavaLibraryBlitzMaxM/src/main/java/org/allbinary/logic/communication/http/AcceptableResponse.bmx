' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http
' juses LogUtil CommonStrings AcceptableResponseUtil

Type AcceptableResponse Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AcceptableResponse()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AcceptableResponse:AcceptableResponse(candidate:String, tagName:String, index:Int)
        Self.jfields_AcceptableResponse()
        Self.logUtil_t.putF(tagName, Self, Self.commonStrings_t.CONSTRUCTOR)
        Local acceptableResponseUtil_l:AcceptableResponseUtil = AcceptableResponseUtil_S.getInstance()
        acceptableResponseUtil_l.candidateVector.addAt(index, candidate)
        acceptableResponseUtil_l.tagNameVector.addAt(index, tagName)
        Return Self
    End Method
End Type

Type AcceptableResponse_S
    Global jinst:AcceptableResponse_S

    Function jc:AcceptableResponse_S()
        If jinst = Null Then
            jinst = New AcceptableResponse_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

