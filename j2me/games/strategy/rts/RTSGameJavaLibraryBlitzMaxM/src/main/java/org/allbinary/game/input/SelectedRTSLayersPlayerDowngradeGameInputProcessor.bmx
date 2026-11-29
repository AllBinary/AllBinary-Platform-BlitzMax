' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses SelectedRTSLayersPlayerGameInputProcessor SelectedRTSLayersPlayerGameInput AllBinaryLayerManager GameKeyEvent Exception

Type SelectedRTSLayersPlayerDowngradeGameInputProcessor Extends SelectedRTSLayersPlayerGameInputProcessor
    

    Method jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor:SelectedRTSLayersPlayerDowngradeGameInputProcessor(selectedRTSLayersPlayerGameInput_l:SelectedRTSLayersPlayerGameInput)
        Self.jinit_SelectedRTSLayersPlayerGameInputProcessor(selectedRTSLayersPlayerGameInput_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.selectedRTSLayersPlayerGameInput_t.downgrade()
    End Method
End Type

Type SelectedRTSLayersPlayerDowngradeGameInputProcessor_S
    Global jinst:SelectedRTSLayersPlayerDowngradeGameInputProcessor_S

    Function jc:SelectedRTSLayersPlayerDowngradeGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SelectedRTSLayersPlayerDowngradeGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

