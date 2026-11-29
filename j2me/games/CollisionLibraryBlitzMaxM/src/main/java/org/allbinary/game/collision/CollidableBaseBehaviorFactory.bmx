' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollidableBaseBehaviorFactoryInterface RuntimeException CollidableBaseBehavior

Type CollidableBaseBehaviorFactory Extends JObject Implements CollidableBaseBehaviorFactoryInterface

    Method jinit_CollidableBaseBehaviorFactory:CollidableBaseBehaviorFactory()
        Return Self
    End Method
    

    Method createBehavior:CollidableBaseBehavior()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type CollidableBaseBehaviorFactory_S
    Global jinst:CollidableBaseBehaviorFactory_S

    Function jc:CollidableBaseBehaviorFactory_S()
        If jinst = Null Then
            jinst = New CollidableBaseBehaviorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

