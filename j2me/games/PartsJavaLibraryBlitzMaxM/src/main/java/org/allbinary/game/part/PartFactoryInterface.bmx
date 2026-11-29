' Generated Code Do Not Modify
' package org.allbinary.game.part
' juses PartInterface AllBinaryLayer RelativeRelationship Exception

Interface PartFactoryInterface
    Method getInstance:PartInterface(sourceLayerInterface:AllBinaryLayer, relativeRelationship_l:RelativeRelationship)
End Interface

Type PartFactoryInterface_S
    Global jinst:PartFactoryInterface_S

    Function jc:PartFactoryInterface_S()
        If jinst = Null Then
            jinst = New PartFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

