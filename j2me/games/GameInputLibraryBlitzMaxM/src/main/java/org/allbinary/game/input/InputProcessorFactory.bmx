' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses InputProcessor

Type InputProcessorFactory Extends JObject
    Field inputProcessor_InputProcessorFactory_t:InputProcessor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputProcessorFactory()
        Self.inputProcessor_InputProcessorFactory_t = New InputProcessor.jinit_InputProcessor()
    End Method

    Method jinit_InputProcessorFactory:InputProcessorFactory()
        Self.jfields_InputProcessorFactory()
        Return Self
    End Method
    

    Method getInputProcessor:InputProcessor()
        Return Self.inputProcessor_InputProcessorFactory_t
    End Method
End Type

Type InputProcessorFactory_S
    Global jinst:InputProcessorFactory_S
    Field instance:InputProcessorFactory

    Function jc:InputProcessorFactory_S()
        If jinst = Null Then
            jinst = New InputProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InputProcessorFactory.jinit_InputProcessorFactory()
    End Method
    

    Function getInstance:InputProcessorFactory()
        Return InputProcessorFactory_S.jc().instance
    End Function
End Type

