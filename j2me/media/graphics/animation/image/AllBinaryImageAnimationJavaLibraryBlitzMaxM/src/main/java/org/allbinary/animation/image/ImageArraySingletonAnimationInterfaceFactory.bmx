' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses SingletonAnimationInterfaceFactory ImageArrayAnimation AnimationBehavior Image Exception

Type ImageArraySingletonAnimationInterfaceFactory Extends SingletonAnimationInterfaceFactory
    

    Method jinit_ImageArraySingletonAnimationInterfaceFactory:ImageArraySingletonAnimationInterfaceFactory(imageArray:Image[])
        Self.jinit_SingletonAnimationInterfaceFactory(New ImageArrayAnimation.jinit_ImageArrayAnimation(imageArray, AnimationBehavior_S.getInstance()))
        Return Self
    End Method
End Type

Type ImageArraySingletonAnimationInterfaceFactory_S
    Global jinst:ImageArraySingletonAnimationInterfaceFactory_S

    Function jc:ImageArraySingletonAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New ImageArraySingletonAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

