' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BaseResourceAnimationInterfaceFactoryInterfaceFactory StdUtil ImageCacheFactory Exception ImageCache ResourceLoadingLevelFactory Features OpenGLFeatureFactory

Type TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory Extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
    

    Method jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory:TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory(name:String)
        Self.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory(name, StdUtil_S.getInstance().createHashtable(), StdUtil_S.getInstance().createHashtable(), StdUtil_S.getInstance().createHashtable())
        Return Self
    End Method
    

    Method init(level:Int)
        Self.initImageCache(ImageCacheFactory_S.getInstance(), level)
    End Method
    

    Method initImageCache(imageCache_l:ImageCache, level:Int)
        If Self.isInitialized() Then
            Return
        End If
        Super.init(level)
    End Method
    

    Method isLoadingLevel:Int(level:Int)
        Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
        If level = resourceLoadingLevelFactory_l.LOAD_TOUCH.getLevel() Then
            Return True
        Else
            Return Super.isLoadingLevel(level)
        End If
        Return False
    End Method
    

    Method isFeature:Int()
        If (Not Features_S.getInstance().isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_S
    Global jinst:TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_S

    Function jc:TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_S()
        If jinst = Null Then
            jinst = New TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactory:TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory()
        Return New TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory("TouchButton Animations")
    End Function
End Type

