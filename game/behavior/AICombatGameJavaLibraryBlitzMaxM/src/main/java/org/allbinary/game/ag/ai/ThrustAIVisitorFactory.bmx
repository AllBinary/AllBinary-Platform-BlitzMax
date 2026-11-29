' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ThrustAIVisitor

Type ThrustAIVisitorFactory Extends JObject

    Method jinit_ThrustAIVisitorFactory:ThrustAIVisitorFactory()
        Return Self
    End Method
End Type

Type ThrustAIVisitorFactory_S
    Global jinst:ThrustAIVisitorFactory_S
    Field instance:ThrustAIVisitor

    Function jc:ThrustAIVisitorFactory_S()
        If jinst = Null Then
            jinst = New ThrustAIVisitorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ThrustAIVisitor.jinit_ThrustAIVisitor()
    End Method
    

    Function getInstance:ThrustAIVisitor()
        Return ThrustAIVisitorFactory_S.jc().instance
    End Function
End Type

