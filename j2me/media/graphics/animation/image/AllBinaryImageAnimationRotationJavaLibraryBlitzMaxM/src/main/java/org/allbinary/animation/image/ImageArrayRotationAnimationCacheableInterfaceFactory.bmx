' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses CacheableInterfaceFactoryInterface ImageArrayRotationAnimationCacheable AnimationBehavior CacheableInterface Exception

Type ImageArrayRotationAnimationCacheableInterfaceFactory Extends JObject Implements CacheableInterfaceFactoryInterface

    Method jinit_ImageArrayRotationAnimationCacheableInterfaceFactory:ImageArrayRotationAnimationCacheableInterfaceFactory()
        Return Self
    End Method
    

    Method getInstance:CacheableInterface(key:Object)
        Return New ImageArrayRotationAnimationCacheable.jinit_ImageArrayRotationAnimationCacheable(key, AnimationBehavior_S.getInstance())
    End Method
End Type

Type ImageArrayRotationAnimationCacheableInterfaceFactory_S
    Global jinst:ImageArrayRotationAnimationCacheableInterfaceFactory_S

    Function jc:ImageArrayRotationAnimationCacheableInterfaceFactory_S()
        If jinst = Null Then
            jinst = New ImageArrayRotationAnimationCacheableInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

