' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses AllBinaryLayer CollidableCompositeLayer

Type CollisionHelper Extends JObject
    Field sourceLayerInterface:AllBinaryLayer
    

    Method jinit_CollisionHelper:CollisionHelper(sourceLayerInterface:AllBinaryLayer)
        Self.sourceLayerInterface = sourceLayerInterface
        Return Self
    End Method
    

    Method isCollidable:Int(layerInterface:CollidableCompositeLayer)
        Return True
    End Method
    

    Method getOwnerLayerInterface:AllBinaryLayer()
        Return Self.sourceLayerInterface
    End Method
    

    Method setOwnerLayerInterface(sourceLayerInterface:AllBinaryLayer)
        Self.sourceLayerInterface = sourceLayerInterface
    End Method
End Type

Type CollisionHelper_S
    Global jinst:CollisionHelper_S

    Function jc:CollisionHelper_S()
        If jinst = Null Then
            jinst = New CollisionHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

