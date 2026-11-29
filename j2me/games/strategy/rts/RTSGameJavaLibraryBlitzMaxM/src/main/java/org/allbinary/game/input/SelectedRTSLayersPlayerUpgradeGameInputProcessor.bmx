' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses SelectedRTSLayersPlayerGameInputProcessor SelectedRTSLayersPlayerGameInput AllBinaryLayerManager GameKeyEvent Exception

Type SelectedRTSLayersPlayerUpgradeGameInputProcessor Extends SelectedRTSLayersPlayerGameInputProcessor
    

    Method jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor:SelectedRTSLayersPlayerUpgradeGameInputProcessor(selectedRTSLayersPlayerGameInput_l:SelectedRTSLayersPlayerGameInput)
        Self.jinit_SelectedRTSLayersPlayerGameInputProcessor(selectedRTSLayersPlayerGameInput_l)
        Return Self
    End Method
    

    Method processEvent(allbinaryLayerManager_l:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        Self.selectedRTSLayersPlayerGameInput_t.upgrade()
    End Method
End Type

Type SelectedRTSLayersPlayerUpgradeGameInputProcessor_S
    Global jinst:SelectedRTSLayersPlayerUpgradeGameInputProcessor_S

    Function jc:SelectedRTSLayersPlayerUpgradeGameInputProcessor_S()
        If jinst = Null Then
            jinst = New SelectedRTSLayersPlayerUpgradeGameInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

