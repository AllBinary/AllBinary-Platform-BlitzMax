' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BasicArrayListResetablePool ImageArrayRotationAnimationCacheableInterfaceFactory PoolInterface CacheableInterfaceFactoryInterface CacheableInterface ImageArrayRotationAnimationInfo ImageArrayRotationAnimationCacheable Exception

Type ImageArrayRotationAnimationPool Extends BasicArrayListResetablePool
    

    Method jinit_ImageArrayRotationAnimationPool:ImageArrayRotationAnimationPool(cacheableInterfaceFactoryInterface_l:CacheableInterfaceFactoryInterface)
        Self.jinit_BasicArrayListResetablePool(cacheableInterfaceFactoryInterface_l)
        Return Self
    End Method
    

    Method remove:CacheableInterface(key:Object)
        Local cacheableInterface_l:CacheableInterface = CacheableInterface(Super.remove(key))
        Local allBinaryImageRotationAnimationInfo:ImageArrayRotationAnimationInfo = ImageArrayRotationAnimationInfo(key)
        Local imageArrayRotationAnimationCacheable_l:ImageArrayRotationAnimationCacheable = (ImageArrayRotationAnimationCacheable(cacheableInterface_l))
        imageArrayRotationAnimationCacheable_l.setImageArray(allBinaryImageRotationAnimationInfo.getImageArray())
        Return cacheableInterface_l
    End Method
End Type

Type ImageArrayRotationAnimationPool_S
    Global jinst:ImageArrayRotationAnimationPool_S
    Field IMAGE_ROTATION_ANIMATION_POOL:PoolInterface

    Function jc:ImageArrayRotationAnimationPool_S()
        If jinst = Null Then
            jinst = New ImageArrayRotationAnimationPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.IMAGE_ROTATION_ANIMATION_POOL = New ImageArrayRotationAnimationPool.jinit_ImageArrayRotationAnimationPool(New ImageArrayRotationAnimationCacheableInterfaceFactory.jinit_ImageArrayRotationAnimationCacheableInterfaceFactory())
    End Method
    

    Function getInstance:PoolInterface()
        Return ImageArrayRotationAnimationPool_S.jc().IMAGE_ROTATION_ANIMATION_POOL
    End Function
End Type

