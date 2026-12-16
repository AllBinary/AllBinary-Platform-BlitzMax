' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses ImageCache ImageCacheFactory PreResourceImageUtil NullGL10 GL10 SynchObject BasicArrayListD BasicArrayList AllBinaryRendererBase3 OpenGLESImage Exception Image NullImage InputStream RuntimeException

Type OpenGLImageCache Extends ImageCache
    Field imageCache_OpenGLImageCache_t:ImageCache
    Field preResourceImageUtil_OpenGLImageCache_t:PreResourceImageUtil
    Field gl_OpenGLImageCache:GL10
    Field lock_OpenGLImageCache:SynchObject
    Field list_OpenGLImageCache_t:BasicArrayList
    Field renderer_OpenGLImageCache:AllBinaryRendererBase3

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLImageCache()
        Self.imageCache_OpenGLImageCache_t = ImageCacheFactory_S.getInstance()
        Self.preResourceImageUtil_OpenGLImageCache_t = PreResourceImageUtil_S.getInstance()
        Self.gl_OpenGLImageCache = NullGL10_S.jc().NULL_GL10
        Self.lock_OpenGLImageCache = New SynchObject.jinit_SynchObject()
        Self.list_OpenGLImageCache_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.renderer_OpenGLImageCache = New AllBinaryRendererBase3.jinit_AllBinaryRendererBase3()
    End Method
    

    Method jinit_OpenGLImageCache:OpenGLImageCache()
        Self.jinit_ImageCache()
        Self.jfields_OpenGLImageCache()
        Return Self
    End Method
    

    Method addListener(renderer:Object)
        Self.renderer_OpenGLImageCache = AllBinaryRendererBase3(renderer)
    End Method
    

    Method update(gl:GL10)
        Self.gl_OpenGLImageCache = gl
        If 1 Then
            If 1 Then
                Local index:Int = Self.list_OpenGLImageCache_t.size() - 1
                #jl1
                While index >= 0
                Local openGLESImage_l:OpenGLESImage = (OpenGLESImage(Self.list_OpenGLImageCache_t.objectArray[index]))
                If openGLESImage_l <> OpenGLESImage_S.jc().NULL_OPENGL_IMAGE Then
                    openGLESImage_l.set(gl)
                End If
                    index :- 1
                Wend
            End If
        End If
    End Method
    

    Method createImage:Image(caller:String, width:Int, height:Int)
        Local textureSize:Int = width
        If height > width Then
            textureSize = height
        End If
        #jl2
        While (textureSize Mod 4) <> 0
            textureSize :+ 1
        Wend
        width = textureSize
        height = textureSize
        Local image2:Image = Self.imageCache_OpenGLImageCache_t.get(caller, width, height)
        Local image_l:Image = Self.preResourceImageUtil_OpenGLImageCache_t.encapsulate(image2)
        If 1 Then
            If image_l <> NullImage_S.jc().NULL_IMAGE Then
                Self.list_OpenGLImageCache_t.add(image_l)
            End If
        End If
        Return image_l
    End Method
    

    Method createImageFromInputStream:Image(key:Object, inputStream_l:InputStream)
        Local cachedImage:Image = Self.imageCache_OpenGLImageCache_t.getWithKey(key)
        Local image_l:Image = Self.preResourceImageUtil_OpenGLImageCache_t.encapsulate(cachedImage)
        If 1 Then
            If image_l <> NullImage_S.jc().NULL_IMAGE Then
                Self.list_OpenGLImageCache_t.add(image_l)
            End If
        End If
        Return image_l
    End Method
    

    Method getGlP:GL10()
        Return Self.gl_OpenGLImageCache
    End Method
    

    Method init(image_l:Image)
        Try
            If 1 Then
                If Self.list_OpenGLImageCache_t.contains(image_l) Then
                    Throw New RuntimeException.jinit_RuntimeException()
                End If
                Self.list_OpenGLImageCache_t.add(image_l)
            End If
            Self.renderer_OpenGLImageCache.add(image_l)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.INIT, e)
        End Try
    End Method
End Type

Type OpenGLImageCache_S
    Global jinst:OpenGLImageCache_S

    Function jc:OpenGLImageCache_S()
        If jinst = Null Then
            jinst = New OpenGLImageCache_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

