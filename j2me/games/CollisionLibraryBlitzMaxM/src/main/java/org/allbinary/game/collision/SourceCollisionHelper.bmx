' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollisionHelper AllBinaryLayer CollidableCompositeLayer

Type SourceCollisionHelper Extends CollisionHelper
    

    Method jinit_SourceCollisionHelper:SourceCollisionHelper(layerInterface:AllBinaryLayer)
        Self.jinit_CollisionHelper(layerInterface)
        Return Self
    End Method
    

    Method isCollidable:Int(layerInterface:CollidableCompositeLayer)
        If Object(Self.sourceLayerInterface) <> Object(layerInterface) Then
            Return True
        End If
        Return False
    End Method
End Type

Type SourceCollisionHelper_S
    Global jinst:SourceCollisionHelper_S

    Function jc:SourceCollisionHelper_S()
        If jinst = Null Then
            jinst = New SourceCollisionHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

