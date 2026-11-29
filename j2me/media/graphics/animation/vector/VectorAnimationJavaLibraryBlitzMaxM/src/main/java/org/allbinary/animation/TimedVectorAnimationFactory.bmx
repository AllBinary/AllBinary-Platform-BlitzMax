' Generated Code Do Not Modify
' package org.allbinary.animation
' juses VectorAnimationFactoryInterface TimedVectorAnimation AnimationBehavior VectorAnimation BasicColor

Type TimedVectorAnimationFactory Extends JObject Implements VectorAnimationFactoryInterface

    Method jinit_TimedVectorAnimationFactory:TimedVectorAnimationFactory()
        Return Self
    End Method
    

    Method getInstance:VectorAnimation(points:Int[][][], basicColor_l:BasicColor)
        Return New TimedVectorAnimation.jinit_TimedVectorAnimation(points, basicColor_l, AnimationBehavior_S.getInstance())
    End Method
End Type

Type TimedVectorAnimationFactory_S
    Global jinst:TimedVectorAnimationFactory_S

    Function jc:TimedVectorAnimationFactory_S()
        If jinst = Null Then
            jinst = New TimedVectorAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

