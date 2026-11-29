' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollidableBaseBehaviorFactory CollidableAlwaysPickupNeverCollideBehavior CollidableBaseBehavior

Type CollidableAlwaysPickupNeverCollideBehaviorFactory Extends CollidableBaseBehaviorFactory
    Field instance_CollidableAlwaysPickupNeverCollideBehaviorFactory:CollidableAlwaysPickupNeverCollideBehavior

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CollidableAlwaysPickupNeverCollideBehaviorFactory()
        Self.instance_CollidableAlwaysPickupNeverCollideBehaviorFactory = New CollidableAlwaysPickupNeverCollideBehavior.jinit_CollidableAlwaysPickupNeverCollideBehavior()
    End Method

    Method jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory:CollidableAlwaysPickupNeverCollideBehaviorFactory()
        Self.jinit_CollidableBaseBehaviorFactory()
        Self.jfields_CollidableAlwaysPickupNeverCollideBehaviorFactory()
        Return Self
    End Method
    

    Method createBehavior:CollidableBaseBehavior()
        Return Self.instance_CollidableAlwaysPickupNeverCollideBehaviorFactory
    End Method
End Type

Type CollidableAlwaysPickupNeverCollideBehaviorFactory_S
    Global jinst:CollidableAlwaysPickupNeverCollideBehaviorFactory_S
    Field instanceC:CollidableAlwaysPickupNeverCollideBehaviorFactory

    Function jc:CollidableAlwaysPickupNeverCollideBehaviorFactory_S()
        If jinst = Null Then
            jinst = New CollidableAlwaysPickupNeverCollideBehaviorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New CollidableAlwaysPickupNeverCollideBehaviorFactory.jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory()
    End Method
    

    Function getInstance:CollidableAlwaysPickupNeverCollideBehaviorFactory()
        Return CollidableAlwaysPickupNeverCollideBehaviorFactory_S.jc().instanceC
    End Function
End Type

