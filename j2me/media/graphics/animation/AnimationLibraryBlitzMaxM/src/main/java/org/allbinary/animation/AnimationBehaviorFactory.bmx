' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationBehavior

Type AnimationBehaviorFactory Extends JObject

    Method jinit_AnimationBehaviorFactory:AnimationBehaviorFactory()
        Return Self
    End Method
    

    Method getOrCreateInstance:AnimationBehavior()
        Return AnimationBehavior_S.getInstance()
    End Method
End Type

Type AnimationBehaviorFactory_S
    Global jinst:AnimationBehaviorFactory_S
    Field instance:AnimationBehaviorFactory

    Function jc:AnimationBehaviorFactory_S()
        If jinst = Null Then
            jinst = New AnimationBehaviorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AnimationBehaviorFactory.jinit_AnimationBehaviorFactory()
    End Method
    

    Function getInstance:AnimationBehaviorFactory()
        Return AnimationBehaviorFactory_S.jc().instance
    End Function
End Type

