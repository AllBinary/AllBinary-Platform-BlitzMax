' Generated Code Do Not Modify
' package org.allbinary.animation
' juses NullIndexedAnimation IndexedAnimationBehavior Graphics

Type NullIndexedAnimationInner Extends NullIndexedAnimation
    

    Method jinit_NullIndexedAnimationInner:NullIndexedAnimationInner()
        Self.jinit_NullIndexedAnimation(New IndexedAnimationBehavior.jinit_IndexedAnimationBehavior(1, 250))
        Return Self
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
    End Method
End Type

Type NullIndexedAnimationInner_S
    Global jinst:NullIndexedAnimationInner_S

    Function jc:NullIndexedAnimationInner_S()
        If jinst = Null Then
            jinst = New NullIndexedAnimationInner_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

