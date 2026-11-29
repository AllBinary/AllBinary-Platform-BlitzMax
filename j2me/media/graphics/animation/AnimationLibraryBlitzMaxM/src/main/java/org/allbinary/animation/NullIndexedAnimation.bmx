' Generated Code Do Not Modify
' package org.allbinary.animation
' juses IndexedAnimation AnimationBehavior Exception

Type NullIndexedAnimation Extends IndexedAnimation
    

    Method jinit_NullIndexedAnimation:NullIndexedAnimation(animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return 0
    End Method
End Type

Type NullIndexedAnimation_S
    Global jinst:NullIndexedAnimation_S

    Function jc:NullIndexedAnimation_S()
        If jinst = Null Then
            jinst = New NullIndexedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

