' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLImageFactory PreLogUtil StringMaker StringUtil

Type OpenGLImageSpecificFactory Extends JObject
    Field imageFactory_OpenGLImageSpecificFactory:OpenGLImageFactory
    Field updating:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLImageSpecificFactory()
        Self.imageFactory_OpenGLImageSpecificFactory = OpenGLImageFactory_S.jc().NULL_OPENGL_IMAGE_FACTORY
        Self.updating = False
    End Method

    Method jinit_OpenGLImageSpecificFactory:OpenGLImageSpecificFactory()
        Self.jfields_OpenGLImageSpecificFactory()
        Return Self
    End Method
    

    Method setImageFactory(imageFactory:OpenGLImageFactory)
        Self.imageFactory_OpenGLImageSpecificFactory = imageFactory
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Selected Image Factory: ").append(StringUtil_S.getInstance().toString(Self.imageFactory_OpenGLImageSpecificFactory)).toString(), Self, "setImageFactory")
    End Method
    

    Method getImageFactory:OpenGLImageFactory()
        Return Self.imageFactory_OpenGLImageSpecificFactory
    End Method
End Type

Type OpenGLImageSpecificFactory_S
    Global jinst:OpenGLImageSpecificFactory_S
    Field instance:OpenGLImageSpecificFactory

    Function jc:OpenGLImageSpecificFactory_S()
        If jinst = Null Then
            jinst = New OpenGLImageSpecificFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLImageSpecificFactory.jinit_OpenGLImageSpecificFactory()
    End Method
    

    Function getInstance:OpenGLImageSpecificFactory()
        Return OpenGLImageSpecificFactory_S.jc().instance
    End Function
End Type

