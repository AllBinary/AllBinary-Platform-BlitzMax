' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item.validation
' juses Visitor BooleanFactory

Type TextItemVisitor Extends Visitor
    

    Method jinit_TextItemVisitor:TextItemVisitor()
        Self.jinit_Visitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Local value:String = String(anyType)
        If (value).Length < 2 Then
            Return BooleanFactory_S.getInstance().TRUE_
        Else
            Return BooleanFactory_S.getInstance().FALSE_
        End If
        Return Null
    End Method
End Type

Type TextItemVisitor_S
    Global jinst:TextItemVisitor_S

    Function jc:TextItemVisitor_S()
        If jinst = Null Then
            jinst = New TextItemVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

