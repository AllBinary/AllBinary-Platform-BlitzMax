' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollidableBaseBehaviorFactory CollidableNeverCollideBehavior CollidableBaseBehavior

Type CollidableNeverCollideBehaviorFactory Extends CollidableBaseBehaviorFactory
    Field instance_CollidableNeverCollideBehaviorFactory:CollidableNeverCollideBehavior

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CollidableNeverCollideBehaviorFactory()
        Self.instance_CollidableNeverCollideBehaviorFactory = New CollidableNeverCollideBehavior.jinit_CollidableNeverCollideBehavior(False)
    End Method

    Method jinit_CollidableNeverCollideBehaviorFactory:CollidableNeverCollideBehaviorFactory()
        Self.jinit_CollidableBaseBehaviorFactory()
        Self.jfields_CollidableNeverCollideBehaviorFactory()
        Return Self
    End Method
    

    Method createBehavior:CollidableBaseBehavior()
        Return Self.instance_CollidableNeverCollideBehaviorFactory
    End Method
End Type

Type CollidableNeverCollideBehaviorFactory_S
    Global jinst:CollidableNeverCollideBehaviorFactory_S
    Field instanceC:CollidableNeverCollideBehaviorFactory

    Function jc:CollidableNeverCollideBehaviorFactory_S()
        If jinst = Null Then
            jinst = New CollidableNeverCollideBehaviorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New CollidableNeverCollideBehaviorFactory.jinit_CollidableNeverCollideBehaviorFactory()
    End Method
    

    Function getInstance:CollidableNeverCollideBehaviorFactory()
        Return CollidableNeverCollideBehaviorFactory_S.jc().instanceC
    End Function
End Type

