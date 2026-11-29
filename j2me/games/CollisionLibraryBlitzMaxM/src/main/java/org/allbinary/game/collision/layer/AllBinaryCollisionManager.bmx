' Generated Code Do Not Modify
' package org.allbinary.game.collision.layer
' juses CollidableInterfaceCompositeInterface ABLayerManager Exception CollidableBaseBehavior CollidableCompositeLayer

Type AllBinaryCollisionManager Extends JObject
    

    Method jinit_AllBinaryCollisionManager:AllBinaryCollisionManager()
        Return Self
    End Method
    

    Method process(layerManager_l:ABLayerManager, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface, startIndex:Int)
        Local size:Int = layerManager_l.getSize()
        If 1 Then
            Local index:Int = startIndex + 1
            #jl1
            While index < size
            Local collidableInterfaceCompositeInterface2:CollidableInterfaceCompositeInterface = CollidableInterfaceCompositeInterface(layerManager_l.getLayerAt(index))
            Self.collide(layerManager_l, collidableInterfaceCompositeInterface_l, collidableInterfaceCompositeInterface2)
                index :+ 1
            Wend
        End If
    End Method
    

    Method collide(layerManager_l:ABLayerManager, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2:CollidableInterfaceCompositeInterface)
        Local collidableBase2:CollidableBaseBehavior = collidableInterfaceCompositeInterface2.getCollidableInferface()
        Local collidableBase:CollidableBaseBehavior = collidableInterfaceCompositeInterface_l.getCollidableInferface()
        If collidableBase2.isCollidable(CollidableCompositeLayer(collidableInterfaceCompositeInterface_l)) Then
            If collidableBase.isCollisionInterface(CollidableCompositeLayer(collidableInterfaceCompositeInterface_l), collidableInterfaceCompositeInterface2) Then
                collidableBase.collideInterface(CollidableCompositeLayer(collidableInterfaceCompositeInterface_l), collidableInterfaceCompositeInterface2)
                collidableBase2.collideInterface(CollidableCompositeLayer(collidableInterfaceCompositeInterface_l), collidableInterfaceCompositeInterface_l)
            End If
        End If
    End Method
End Type

Type AllBinaryCollisionManager_S
    Global jinst:AllBinaryCollisionManager_S
    Field allBinaryCollisionManager_t:AllBinaryCollisionManager

    Function jc:AllBinaryCollisionManager_S()
        If jinst = Null Then
            jinst = New AllBinaryCollisionManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.allBinaryCollisionManager_t = New AllBinaryCollisionManager.jinit_AllBinaryCollisionManager()
    End Method
    

    Function getInstance:AllBinaryCollisionManager()
        Return AllBinaryCollisionManager_S.jc().allBinaryCollisionManager_t
    End Function
End Type

