' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollidableBaseBehavior

Interface CollidableBaseBehaviorFactoryInterface
    Method createBehavior:CollidableBaseBehavior()
End Interface

Type CollidableBaseBehaviorFactoryInterface_S
    Global jinst:CollidableBaseBehaviorFactoryInterface_S

    Function jc:CollidableBaseBehaviorFactoryInterface_S()
        If jinst = Null Then
            jinst = New CollidableBaseBehaviorFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

