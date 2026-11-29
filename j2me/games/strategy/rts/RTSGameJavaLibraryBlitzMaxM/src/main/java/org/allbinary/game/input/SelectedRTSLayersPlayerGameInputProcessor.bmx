' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses GameInputProcessor SelectedRTSLayersPlayerGameInput

Type SelectedRTSLayersPlayerGameInputProcessor Extends GameInputProcessor
    Field selectedRTSLayersPlayerGameInput_t:SelectedRTSLayersPlayerGameInput
    

    Method jinit_SelectedRTSLayersPlayerGameInputProcessor:SelectedRTSLayersPlayerGameInputProcessor(selectedRTSLayersPlayerGameInput_l:SelectedRTSLayersPlayerGameInput)
        Self.jinit_GameInputProcessor()
        Self.selectedRTSLayersPlayerGameInput_t = selectedRTSLayersPlayerGameInput_l
        Return Self
    End Method
End Type

Type SelectedRTSLayersPlayerGameInputProcessor_S
    Global jinst:SelectedRTSLayersPlayerGameInputProcessor_S

    Function jc:SelectedRTSLayersPlayerGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SelectedRTSLayersPlayerGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

