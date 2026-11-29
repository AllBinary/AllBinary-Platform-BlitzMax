' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses LayerProcessor OptimizedAllBinaryCollisionLayerManager CollidableCompositeLayer CollidableBaseBehavior ABLayerManager AllBinaryLayerManager AllBinaryLayer Exception

Type OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer Extends LayerProcessor
    

    Method jinit_OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer:OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer()
        Self.jinit_LayerProcessor(New OptimizedAllBinaryCollisionLayerManager.jinit_OptimizedAllBinaryCollisionLayerManager())
        Return Self
    End Method
    

    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, startIndex:Int)
        Local collidableInterfaceCompositeInterface:CollidableCompositeLayer = CollidableCompositeLayer(layerInterface)
        Local collidableBase:CollidableBaseBehavior = collidableInterfaceCompositeInterface.getCollidableInferface()
        If collidableBase.isCollidable(collidableInterfaceCompositeInterface) Then
            Local layerManager_l:ABLayerManager = Self.getLayerManager()
            Local size:Int = layerManager_l.getSize()
            Local collidableInterfaceCompositeInterface2:CollidableCompositeLayer
            Local collidableBase2:CollidableBaseBehavior
            If 1 Then
                Local index:Int = startIndex + 1
                #jl1
                While index < size
                collidableInterfaceCompositeInterface2 = CollidableCompositeLayer(layerManager_l.getLayerAt(index))
                collidableBase2 = collidableInterfaceCompositeInterface2.getCollidableInferface()
                If collidableBase2.isCollidable(collidableInterfaceCompositeInterface) And collidableBase.isCollision(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2) Then
                    collidableBase.collide(collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)
                    collidableBase2.collide(collidableInterfaceCompositeInterface2, collidableInterfaceCompositeInterface)
                End If
                    index :+ 1
                Wend
            End If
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

Type OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_S
    Global jinst:OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_S

    Function jc:OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_S()
        If jinst = Null Then
            jinst = New OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

