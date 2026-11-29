' Generated Code Do Not Modify
' package org.allbinary.game.state
' juses GameState Exception

Interface GameStateCompositeInterface
    Method setGameState(gameState_l:GameState)
    Method getGameState:GameState()
End Interface

Type GameStateCompositeInterface_S
    Global jinst:GameStateCompositeInterface_S

    Function jc:GameStateCompositeInterface_S()
        If jinst = Null Then
            jinst = New GameStateCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

