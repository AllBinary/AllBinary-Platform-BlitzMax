' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory OpenGLImageCacheFactory Exception Features OpenGLFeatureFactory

Type TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory Extends TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory
    

    Method jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory:TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory()
        Self.jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory("OpenGL TouchButton Animations")
        Return Self
    End Method
    

    Method init(level:Int)
        Super.initImageCache(OpenGLImageCacheFactory_S.getInstance(), level)
    End Method
    

    Method isFeature:Int()
        If Features_S.getInstance().isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_S
    Global jinst:TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_S

    Function jc:TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_S()
        If jinst = Null Then
            jinst = New TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

