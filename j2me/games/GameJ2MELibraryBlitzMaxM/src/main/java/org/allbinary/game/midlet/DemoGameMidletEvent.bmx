' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses AllBinaryEventObject DemoGameMidletState

Type DemoGameMidletEvent Extends AllBinaryEventObject
    Field demoGameMidletState_DemoGameMidletEvent_t:DemoGameMidletState
    

    Method jinit_DemoGameMidletEvent:DemoGameMidletEvent(anyType:Object, demoGameMidletState_l:DemoGameMidletState)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.demoGameMidletState_DemoGameMidletEvent_t = demoGameMidletState_l
        Return Self
    End Method
    

    Method init(anyType:Object)
        Self.setSource(anyType)
    End Method
    

    Method setDemoGameMidletState(demoGameMidletState_l:DemoGameMidletState)
        Self.demoGameMidletState_DemoGameMidletEvent_t = demoGameMidletState_l
    End Method
    

    Method getDemoGameMidletState:DemoGameMidletState()
        Return Self.demoGameMidletState_DemoGameMidletEvent_t
    End Method
End Type

Type DemoGameMidletEvent_S
    Global jinst:DemoGameMidletEvent_S

    Function jc:DemoGameMidletEvent_S()
        If jinst = Null Then
            jinst = New DemoGameMidletEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

