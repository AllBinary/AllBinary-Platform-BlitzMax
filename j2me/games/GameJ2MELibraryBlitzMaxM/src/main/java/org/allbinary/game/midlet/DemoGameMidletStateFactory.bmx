' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses DemoGameMidletState

Type DemoGameMidletStateFactory Extends JObject
    Field NONE:DemoGameMidletState
    Field START_DEMO:DemoGameMidletState
    Field START_GAME:DemoGameMidletState
    Field START_INPUT_MAPPING:DemoGameMidletState

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DemoGameMidletStateFactory()
        Self.NONE = New DemoGameMidletState.jinit_DemoGameMidletState()
        Self.START_DEMO = New DemoGameMidletState.jinit_DemoGameMidletState()
        Self.START_GAME = New DemoGameMidletState.jinit_DemoGameMidletState()
        Self.START_INPUT_MAPPING = New DemoGameMidletState.jinit_DemoGameMidletState()
    End Method
    

    Method jinit_DemoGameMidletStateFactory:DemoGameMidletStateFactory()
        Self.jfields_DemoGameMidletStateFactory()
        Return Self
    End Method
End Type

Type DemoGameMidletStateFactory_S
    Global jinst:DemoGameMidletStateFactory_S
    Field STATE:DemoGameMidletStateFactory

    Function jc:DemoGameMidletStateFactory_S()
        If jinst = Null Then
            jinst = New DemoGameMidletStateFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.STATE = New DemoGameMidletStateFactory.jinit_DemoGameMidletStateFactory()
    End Method
    

    Function getInstance:DemoGameMidletStateFactory()
        Return DemoGameMidletStateFactory_S.jc().STATE
    End Function
End Type

