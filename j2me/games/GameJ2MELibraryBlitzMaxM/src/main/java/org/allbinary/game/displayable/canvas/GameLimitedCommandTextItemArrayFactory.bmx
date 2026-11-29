' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses CommandTextItemArrayFactory LimitCommandsVisitor

Type GameLimitedCommandTextItemArrayFactory Extends JObject
    Field commandTextItemArrayFactory_GameLimitedCommandTextItemArrayFactory_t:CommandTextItemArrayFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameLimitedCommandTextItemArrayFactory()
        Self.commandTextItemArrayFactory_GameLimitedCommandTextItemArrayFactory_t = New CommandTextItemArrayFactory.jinit_CommandTextItemArrayFactory(New LimitCommandsVisitor.jinit_LimitCommandsVisitor())
    End Method

    Method jinit_GameLimitedCommandTextItemArrayFactory:GameLimitedCommandTextItemArrayFactory()
        Self.jfields_GameLimitedCommandTextItemArrayFactory()
        Return Self
    End Method
    

    Method getCommandTextItemArrayFactory:CommandTextItemArrayFactory()
        Return Self.commandTextItemArrayFactory_GameLimitedCommandTextItemArrayFactory_t
    End Method
End Type

Type GameLimitedCommandTextItemArrayFactory_S
    Global jinst:GameLimitedCommandTextItemArrayFactory_S
    Field instance:GameLimitedCommandTextItemArrayFactory

    Function jc:GameLimitedCommandTextItemArrayFactory_S()
        If jinst = Null Then
            jinst = New GameLimitedCommandTextItemArrayFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameLimitedCommandTextItemArrayFactory.jinit_GameLimitedCommandTextItemArrayFactory()
    End Method
    

    Function getInstance:GameLimitedCommandTextItemArrayFactory()
        Return GameLimitedCommandTextItemArrayFactory_S.jc().instance
    End Function
End Type

