' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ArtificialIntelligenceInterfaceFactoryInterface Canvas SpinnerAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput

Type SpinnerAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_SpinnerAIFactory:SpinnerAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Local direction:Int[] = [Int(Canvas_S.jc().LEFT)]
        Return New SpinnerAI.jinit_SpinnerAI(direction, ownerLayerInterface, gameInput_l)
    End Method
End Type

Type SpinnerAIFactory_S
    Global jinst:SpinnerAIFactory_S

    Function jc:SpinnerAIFactory_S()
        If jinst = Null Then
            jinst = New SpinnerAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

