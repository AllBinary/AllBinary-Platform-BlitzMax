' Generated Code Do Not Modify
' package org.allbinary.animation
' juses VectorAnimationFactoryInterface VectorAnimation AnimationBehavior BasicColor

Type VectorAnimationFactory Extends JObject Implements VectorAnimationFactoryInterface

    Method jinit_VectorAnimationFactory:VectorAnimationFactory()
        Return Self
    End Method
    

    Method getInstance:VectorAnimation(points:Int[][][], basicColor_l:BasicColor)
        Return New VectorAnimation.jinit_VectorAnimation(points, basicColor_l, AnimationBehavior_S.getInstance())
    End Method
End Type

Type VectorAnimationFactory_S
    Global jinst:VectorAnimationFactory_S

    Function jc:VectorAnimationFactory_S()
        If jinst = Null Then
            jinst = New VectorAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

