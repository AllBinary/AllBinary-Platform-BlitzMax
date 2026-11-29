' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses CommandTextItemArrayFactory LimitCommandsVisitor

Type DemoLimitedCommandTextItemArrayFactory Extends JObject
    Field commandTextItemArrayFactory_DemoLimitedCommandTextItemArrayFactory_t:CommandTextItemArrayFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DemoLimitedCommandTextItemArrayFactory()
        Self.commandTextItemArrayFactory_DemoLimitedCommandTextItemArrayFactory_t = New CommandTextItemArrayFactory.jinit_CommandTextItemArrayFactory(New LimitCommandsVisitor.jinit_LimitCommandsVisitor())
    End Method

    Method jinit_DemoLimitedCommandTextItemArrayFactory:DemoLimitedCommandTextItemArrayFactory()
        Self.jfields_DemoLimitedCommandTextItemArrayFactory()
        Return Self
    End Method
    

    Method getCommandTextItemArrayFactory:CommandTextItemArrayFactory()
        Return Self.commandTextItemArrayFactory_DemoLimitedCommandTextItemArrayFactory_t
    End Method
End Type

Type DemoLimitedCommandTextItemArrayFactory_S
    Global jinst:DemoLimitedCommandTextItemArrayFactory_S
    Field instance:DemoLimitedCommandTextItemArrayFactory

    Function jc:DemoLimitedCommandTextItemArrayFactory_S()
        If jinst = Null Then
            jinst = New DemoLimitedCommandTextItemArrayFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DemoLimitedCommandTextItemArrayFactory.jinit_DemoLimitedCommandTextItemArrayFactory()
    End Method
    

    Function getInstance:DemoLimitedCommandTextItemArrayFactory()
        Return DemoLimitedCommandTextItemArrayFactory_S.jc().instance
    End Function
End Type

