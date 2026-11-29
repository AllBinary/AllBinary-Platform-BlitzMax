' Generated Code Do Not Modify
' package org.allbinary.game.collision.layer
' juses LayerProcessor CollidableInterfaceLayerManager CollidableInterfaceCompositeInterface CollidableCompositeLayer AllBinaryCollisionManager AllBinaryLayerManager AllBinaryLayer Exception

Type CollidableInterfaceLayerProcessor Extends LayerProcessor
    

    Method jinit_CollidableInterfaceLayerProcessor:CollidableInterfaceLayerProcessor()
        Self.jinit_LayerProcessor(New CollidableInterfaceLayerManager.jinit_CollidableInterfaceLayerManager())
        Return Self
    End Method
    

    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, index:Int)
        Local collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface = CollidableInterfaceCompositeInterface(layerInterface)
        If collidableInterfaceCompositeInterface_l.getCollidableInferface().isCollidable(CollidableCompositeLayer(collidableInterfaceCompositeInterface_l)) Then
            AllBinaryCollisionManager_S.getInstance().process(Self.getLayerManager(), collidableInterfaceCompositeInterface_l, index)
        End If
    End Method
    

    Method isProcessorLayer:Int(layerInterface:AllBinaryLayer)
        If layerInterface.implmentsCollidableInterface() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type CollidableInterfaceLayerProcessor_S
    Global jinst:CollidableInterfaceLayerProcessor_S

    Function jc:CollidableInterfaceLayerProcessor_S()
        If jinst = Null Then
            jinst = New CollidableInterfaceLayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

