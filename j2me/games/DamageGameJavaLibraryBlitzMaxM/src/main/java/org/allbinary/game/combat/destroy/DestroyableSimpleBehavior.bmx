' Generated Code Do Not Modify
' package org.allbinary.game.combat.destroy
' juses DestroyableBaseBehavior CollidableCompositeLayer DestroyedLayerProcessor

Type DestroyableSimpleBehavior Extends DestroyableBaseBehavior
    Field ownerLayer:CollidableCompositeLayer
    Field destroyed_DestroyableSimpleBehavior:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DestroyableSimpleBehavior()
        Self.destroyed_DestroyableSimpleBehavior = False
    End Method
    

    Method jinit_DestroyableSimpleBehavior:DestroyableSimpleBehavior(ownerLayer:CollidableCompositeLayer)
        Self.jinit_DestroyableBaseBehavior()
        Self.jfields_DestroyableSimpleBehavior()
        Self.ownerLayer = ownerLayer
        Return Self
    End Method
    

    Method isDestroyed:Int()
        Return Self.destroyed_DestroyableSimpleBehavior
    End Method
    

    Method setDestroyed(destroyed:Int)
        Self.destroyed_DestroyableSimpleBehavior = destroyed
        If Self.isDestroyed() Then
            DestroyedLayerProcessor_S.getInstance().add(Self.ownerLayer)
        End If
    End Method
End Type

Type DestroyableSimpleBehavior_S
    Global jinst:DestroyableSimpleBehavior_S

    Function jc:DestroyableSimpleBehavior_S()
        If jinst = Null Then
            jinst = New DestroyableSimpleBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

