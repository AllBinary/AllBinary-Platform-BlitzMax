' Generated Code Do Not Modify
' package org.allbinary.animation
' juses

Type AnimationBehavior Extends JObject

    Method jinit_AnimationBehavior:AnimationBehavior()
        Return Self
    End Method
    

    Method reset()
    End Method
End Type

Type AnimationBehavior_S
    Global jinst:AnimationBehavior_S
    Field instance:AnimationBehavior

    Function jc:AnimationBehavior_S()
        If jinst = Null Then
            jinst = New AnimationBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AnimationBehavior.jinit_AnimationBehavior()
    End Method
    

    Function getInstance:AnimationBehavior()
        Return AnimationBehavior_S.jc().instance
    End Function
End Type

