' Generated Code Do Not Modify
' package org.allbinary.animation
' juses NullRotationAnimation AngleInfo AngleFactory CircularIndexUtil IndexedAnimationBehavior Graphics

Type NullRotationAnimation2 Extends NullRotationAnimation
    

    Method jinit_NullRotationAnimation2:NullRotationAnimation2()
        Self.jinit_NullRotationAnimation(AngleInfo_S.getInstance(AngleFactory_S.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil_S.createInstance(4), New IndexedAnimationBehavior.jinit_IndexedAnimationBehavior(1, 250))
        Return Self
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
    End Method
End Type

Type NullRotationAnimation2_S
    Global jinst:NullRotationAnimation2_S

    Function jc:NullRotationAnimation2_S()
        If jinst = Null Then
            jinst = New NullRotationAnimation2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

