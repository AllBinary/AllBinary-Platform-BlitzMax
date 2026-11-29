' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PlayerGameInput BasicArrayListD GameKeyEvent

Type NoPlayerGameInput Extends PlayerGameInput
    

    Method jinit_NoPlayerGameInput:NoPlayerGameInput()
        Self.jinit_PlayerGameInput(New BasicArrayListD.jinit_BasicArrayListD(), New BasicArrayListD.jinit_BasicArrayListD(), -1)
        Return Self
    End Method
    

    Method onDownGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
    End Method
    

    Method onUpGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
    End Method
End Type

Type NoPlayerGameInput_S
    Global jinst:NoPlayerGameInput_S
    Field SINGLETON:NoPlayerGameInput

    Function jc:NoPlayerGameInput_S()
        If jinst = Null Then
            jinst = New NoPlayerGameInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NoPlayerGameInput.jinit_NoPlayerGameInput()
    End Method
    

    Function getInstance:NoPlayerGameInput()
        Return NoPlayerGameInput_S.jc().SINGLETON
    End Function
End Type

