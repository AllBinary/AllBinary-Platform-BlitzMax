' Generated Code Do Not Modify
' package org.allbinary.ai
' juses LayerProcessor ArtificialIntelligenceLayerManager ArtificialIntelligenceCompositeInterface AllBinaryLayerManager AllBinaryLayer Exception

Type ArtificialIntelligenceLayerProcessor Extends LayerProcessor
    

    Method jinit_ArtificialIntelligenceLayerProcessor:ArtificialIntelligenceLayerProcessor()
        Self.jinit_LayerProcessor(New ArtificialIntelligenceLayerManager.jinit_ArtificialIntelligenceLayerManager())
        Return Self
    End Method
    

    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, index:Int)
        Local artificialIntelligenceCompositeInterface_l:ArtificialIntelligenceCompositeInterface = ArtificialIntelligenceCompositeInterface(layerInterface)
        artificialIntelligenceCompositeInterface_l.getArtificialIntelligenceInterface().processAI(allBinaryLayerManager_l)
    End Method
    

    Method isProcessorLayer:Int(layerInterface:AllBinaryLayer)
        If layerInterface.implmentsArtificialIntelligenceCompositeInterface() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type ArtificialIntelligenceLayerProcessor_S
    Global jinst:ArtificialIntelligenceLayerProcessor_S

    Function jc:ArtificialIntelligenceLayerProcessor_S()
        If jinst = Null Then
            jinst = New ArtificialIntelligenceLayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

