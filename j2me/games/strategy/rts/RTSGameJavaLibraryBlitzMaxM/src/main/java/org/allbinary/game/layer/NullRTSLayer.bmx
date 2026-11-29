' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses NullPathFindingLayer RTSPlayerLayerInterface RuntimeException AllBinaryLayerManager Exception GameNotificationHud ScrollSelectionForm PlayerGameInput AllBinaryEventObject DestroyedEvent Capital NullRTSFormInputFactory RTSFormInput Sound PlayerOwnedRTSLayers

Type NullRTSLayer Extends NullPathFindingLayer Implements RTSPlayerLayerInterface

    Method jinit_NullRTSLayer:NullRTSLayer()
        Self.jinit_NullPathFindingLayer()
        Return Self
    End Method
    

    Method getName:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method processInput(layerManager:AllBinaryLayerManager)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method initInputProcessors()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGameNotificationHud:GameNotificationHud()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCurrentScrollSelectionForm:ScrollSelectionForm()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setCurrentScrollSelectionForm(currentScrollSelectionForm:ScrollSelectionForm)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getBuildingScrollSelectionForm:ScrollSelectionForm()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getPlayerGameInput:PlayerGameInput()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method onDestroyed(destroyedEvent_l:DestroyedEvent)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCapital:Capital()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getRTSFormInput:RTSFormInput()
        Return NullRTSFormInputFactory_S.getInstance()
    End Method
    

    Method add(sound_l:Sound)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getPlayerOwnedRTSLayers:PlayerOwnedRTSLayers()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method implmentsArtificialIntelligenceCompositeInterface:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type NullRTSLayer_S
    Global jinst:NullRTSLayer_S
    Field NULL_RTS_LAYER:NullRTSLayer

    Function jc:NullRTSLayer_S()
        If jinst = Null Then
            jinst = New NullRTSLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_RTS_LAYER = New NullRTSLayer.jinit_NullRTSLayer()
    End Method
End Type

