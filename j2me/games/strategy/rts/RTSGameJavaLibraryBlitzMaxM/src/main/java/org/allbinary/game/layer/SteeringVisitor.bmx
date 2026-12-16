' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses Visitor BasicArrayListD BasicArrayList

Type SteeringVisitor Extends Visitor
    Field list_SteeringVisitor_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SteeringVisitor()
        Self.list_SteeringVisitor_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_SteeringVisitor:SteeringVisitor()
        Self.jinit_Visitor()
        Self.jfields_SteeringVisitor()
        Return Self
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_SteeringVisitor_t
    End Method
End Type

Type SteeringVisitor_S
    Global jinst:SteeringVisitor_S

    Function jc:SteeringVisitor_S()
        If jinst = Null Then
            jinst = New SteeringVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

