' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item.validation
' juses Visitor BooleanFactory

Type AllCommandsVisitor Extends Visitor
    

    Method jinit_AllCommandsVisitor:AllCommandsVisitor()
        Self.jinit_Visitor()
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Return BooleanFactory_S.getInstance().TRUE_
    End Method
End Type

Type AllCommandsVisitor_S
    Global jinst:AllCommandsVisitor_S

    Function jc:AllCommandsVisitor_S()
        If jinst = Null Then
            jinst = New AllCommandsVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

