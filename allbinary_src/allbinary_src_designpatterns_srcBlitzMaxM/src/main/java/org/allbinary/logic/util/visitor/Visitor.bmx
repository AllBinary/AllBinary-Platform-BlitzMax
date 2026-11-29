' Generated Code Do Not Modify
' package org.allbinary.logic.util.visitor
' juses VisitorInterface NullUtil

Type Visitor Extends JObject Implements VisitorInterface
    Field nullUtil_t:NullUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Visitor()
        Self.nullUtil_t = NullUtil_S.getInstance()
    End Method

    Method jinit_Visitor:Visitor()
        Self.jfields_Visitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Return Self.nullUtil_t.NULL_OBJECT
    End Method
End Type

Type Visitor_S
    Global jinst:Visitor_S
    Field instance:Visitor

    Function jc:Visitor_S()
        If jinst = Null Then
            jinst = New Visitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New Visitor.jinit_Visitor()
    End Method
    

    Function getInstance:Visitor()
        Return Visitor_S.jc().instance
    End Function
End Type

