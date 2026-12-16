' Generated Code Do Not Modify
' package org.allbinary.game.displayable
' juses BasicArrayListD BasicArrayList DisplayChangeEventHandler DisplayChangeEventListener BasicEventHandler

Type GameLevelDisplayChangeEventListenersFactory Extends JObject
    Field list_GameLevelDisplayChangeEventListenersFactory_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameLevelDisplayChangeEventListenersFactory()
        Self.list_GameLevelDisplayChangeEventListenersFactory_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_GameLevelDisplayChangeEventListenersFactory:GameLevelDisplayChangeEventListenersFactory()
        Self.jfields_GameLevelDisplayChangeEventListenersFactory()
        Return Self
    End Method
    

    Method add(displayChangeEventListener_l:DisplayChangeEventListener)
        Self.list_GameLevelDisplayChangeEventListenersFactory_t.add(displayChangeEventListener_l)
        DisplayChangeEventHandler_S.getInstance().addListenerInterface(displayChangeEventListener_l)
    End Method
    

    Method clear()
        Local displayChangeEventHandler_l:BasicEventHandler = DisplayChangeEventHandler_S.getInstance()
        Local displayChangeEventListener_l:DisplayChangeEventListener
        If 1 Then
            Local index:Int = Self.list_GameLevelDisplayChangeEventListenersFactory_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            displayChangeEventListener_l = DisplayChangeEventListener(Self.list_GameLevelDisplayChangeEventListenersFactory_t.objectArray[index])
            displayChangeEventHandler_l.removeListener(displayChangeEventListener_l)
            Wend
        End If
        Self.list_GameLevelDisplayChangeEventListenersFactory_t.clear()
    End Method
End Type

Type GameLevelDisplayChangeEventListenersFactory_S
    Global jinst:GameLevelDisplayChangeEventListenersFactory_S
    Field instance:GameLevelDisplayChangeEventListenersFactory

    Function jc:GameLevelDisplayChangeEventListenersFactory_S()
        If jinst = Null Then
            jinst = New GameLevelDisplayChangeEventListenersFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameLevelDisplayChangeEventListenersFactory.jinit_GameLevelDisplayChangeEventListenersFactory()
    End Method
    

    Function getInstance:GameLevelDisplayChangeEventListenersFactory()
        Return GameLevelDisplayChangeEventListenersFactory_S.jc().instance
    End Function
End Type

