' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http
' juses TsUtil AcceptableResponseFactory BasicArrayListD BasicArrayList

Type AcceptableResponseUtil Extends JObject
    Field candidateVector:BasicArrayList
    Field tagNameVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AcceptableResponseUtil()
        Self.candidateVector = New BasicArrayListD.jinit_BasicArrayListD()
        Self.tagNameVector = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_AcceptableResponseUtil:AcceptableResponseUtil()
        Self.jfields_AcceptableResponseUtil()
        Return Self
    End Method
    

    Method get:String(index:Int)
        Return String(Self.candidateVector.get(index))
    End Method
    

    Method getTagName:String(index:Int)
        Return String(Self.tagNameVector.get(index))
    End Method
    

    Method size:Int()
        Return Self.candidateVector.size()
    End Method
End Type

Type AcceptableResponseUtil_S
    Global jinst:AcceptableResponseUtil_S
    Field instance:AcceptableResponseUtil

    Function jc:AcceptableResponseUtil_S()
        If jinst = Null Then
            jinst = New AcceptableResponseUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AcceptableResponseUtil.jinit_AcceptableResponseUtil()
        TsUtil_S.getInstance().hashCode(AcceptableResponseFactory_S.getInstance().HTML)
    End Method
    

    Function getInstance:AcceptableResponseUtil()
        Return AcceptableResponseUtil_S.jc().instance
    End Function
    
End Type

