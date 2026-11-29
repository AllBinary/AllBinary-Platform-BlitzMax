' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses LastKeyAIVisitor

Type LastKeyAIVisitorFactory Extends JObject

    Method jinit_LastKeyAIVisitorFactory:LastKeyAIVisitorFactory()
        Return Self
    End Method
End Type

Type LastKeyAIVisitorFactory_S
    Global jinst:LastKeyAIVisitorFactory_S
    Field instance:LastKeyAIVisitor

    Function jc:LastKeyAIVisitorFactory_S()
        If jinst = Null Then
            jinst = New LastKeyAIVisitorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LastKeyAIVisitor.jinit_LastKeyAIVisitor()
    End Method
    

    Function getInstance:LastKeyAIVisitor()
        Return LastKeyAIVisitorFactory_S.jc().instance
    End Function
End Type

