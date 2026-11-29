' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PlayerGameInputCompositeInterface StringUtil AllBinaryLayerManager Exception NoPlayerGameInput PlayerGameInput

Type NullPlayerGameInputComposite Extends JObject Implements PlayerGameInputCompositeInterface

    Method jinit_NullPlayerGameInputComposite:NullPlayerGameInputComposite()
        Return Self
    End Method
    

    Method getName:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method processInput(layerManager:AllBinaryLayerManager)
    End Method
    

    Method initInputProcessors()
    End Method
    

    Method getPlayerGameInput:PlayerGameInput()
        Return NoPlayerGameInput_S.getInstance()
    End Method
End Type

Type NullPlayerGameInputComposite_S
    Global jinst:NullPlayerGameInputComposite_S
    Field NULL_PLAYER_GAME_INPUT_COMPOSITE:NullPlayerGameInputComposite

    Function jc:NullPlayerGameInputComposite_S()
        If jinst = Null Then
            jinst = New NullPlayerGameInputComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PLAYER_GAME_INPUT_COMPOSITE = New NullPlayerGameInputComposite.jinit_NullPlayerGameInputComposite()
    End Method
End Type

