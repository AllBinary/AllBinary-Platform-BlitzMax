' Generated Code Do Not Modify
' package org.allbinary.game.ai
' juses ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput Exception

Interface ArtificialIntelligenceInterfaceFactoryInterface
    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
End Interface

Type ArtificialIntelligenceInterfaceFactoryInterface_S
    Global jinst:ArtificialIntelligenceInterfaceFactoryInterface_S

    Function jc:ArtificialIntelligenceInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New ArtificialIntelligenceInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

