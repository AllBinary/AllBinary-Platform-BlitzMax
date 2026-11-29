' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLESImage GLUtil ByteBuffer ByteOrder FloatBuffer Image PlatformBitmapBaseFactory PlatformTextureBaseFactory GL10 OpenGLLogUtil GL DisplayInfoSingleton

Type OpenGLESGL11VBOImage Extends OpenGLESImage
    Field glUtil_OpenGLESGL11VBOImage_t:GLUtil
    Field textureVertexFloatBuffer_OpenGLESGL11VBOImage:FloatBuffer
    Field regionRectangleFloatArray:Float[]
    Field regionRectangleVertexFloatBuffer:FloatBuffer
    Field regionTextureRectangleFloatArray_OpenGLESGL11VBOImage:Float[]
    Field regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage:FloatBuffer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESGL11VBOImage()
        Self.glUtil_OpenGLESGL11VBOImage_t = GLUtil_S.getInstance()
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage = ByteBuffer_S.allocateDirect((4 * 4) * 2).order(ByteOrder_S.nativeOrder()).asFloatBuffer()
        Self.regionRectangleFloatArray = [Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float)]
        Self.regionRectangleVertexFloatBuffer = ByteBuffer_S.allocateDirect((4 * 4) * 3).order(ByteOrder_S.nativeOrder()).asFloatBuffer()
        Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage = New Float[8]
        Self.regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage = ByteBuffer_S.allocateDirect((4 * 4) * 2).order(ByteOrder_S.nativeOrder()).asFloatBuffer()
    End Method
    

    Method jinit_OpenGLESGL11VBOImage:OpenGLESGL11VBOImage(image_l:Image, bitmapFactory:PlatformBitmapBaseFactory, textureFactory:PlatformTextureBaseFactory)
        Self.jinit_OpenGLESImage(image_l, bitmapFactory, textureFactory)
        Self.jfields_OpenGLESGL11VBOImage()
        Self.initVertices()
        Self.regionRectangleVertexFloatBuffer.put(FloatBuffer_S.wrap(Self.regionRectangleFloatArray))
        Self.regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage.put(FloatBuffer_S.wrap(Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage))
        Return Self
    End Method
    

    Method initVertices()
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(0.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(1.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(1.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(1.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(0.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(0.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(1.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage.put(0.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage.rewind()
    End Method
    

    Method set(gl_l:GL)
        Local gl10_l:GL10 = GL10(gl_l)
        If Super.initTexture(gl10_l) Then
            Self.textureFactory.load(gl10_l, GL10_S.jc().GL_TEXTURE_2D, 0, Self, 0, True)
            gl10_l.glDisable(GL10_S.jc().GL_TEXTURE_2D)
            OpenGLLogUtil_S.getInstance().logError(gl10_l, Self)
        End If
    End Method
    

    Method drawRegion(gl_l:GL10, viewHeight:Int, x_src:Float, y_src:Float, width:Float, height:Float, x:Int, y:Int, z:Int)
        Self.regionRectangleFloatArray[0] = Float(x)
        Self.regionRectangleFloatArray[7] = Float(viewHeight - y)
        Self.regionRectangleFloatArray[1] = Self.regionRectangleFloatArray[7] - height
        Self.regionRectangleFloatArray[3] = Float(x) + width
        Self.regionRectangleFloatArray[4] = Self.regionRectangleFloatArray[1]
        Self.regionRectangleFloatArray[6] = Float(x)
        Self.regionRectangleFloatArray[9] = Self.regionRectangleFloatArray[3]
        Self.regionRectangleFloatArray[10] = Self.regionRectangleFloatArray[7]
        Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[0] = x_src / Float(Self.getWidth())
        Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[1] = (y_src + height) / Float(Self.getHeight())
        Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[2] = (x_src + width) / Float(Self.getWidth())
        Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[3] = Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[1]
        Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[4] = Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[0]
        Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[5] = y_src / Float(Self.getHeight())
        Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[6] = Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[2]
        Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[7] = Self.regionTextureRectangleFloatArray_OpenGLESGL11VBOImage[5]
        Self.glUtil_OpenGLESGL11VBOImage_t.position(Self.regionRectangleVertexFloatBuffer, 0)
        gl_l.glVertexPointer(3, GL10_S.jc().GL_FLOAT, 0, Self.regionRectangleVertexFloatBuffer)
        gl_l.glEnableClientState(GL10_S.jc().GL_VERTEX_ARRAY)
        gl_l.glEnable(GL10_S.jc().GL_TEXTURE_2D)
        gl_l.glBindTexture(GL10_S.jc().GL_TEXTURE_2D, Self.openGLESImageProperties_t.textureID)
        gl_l.glEnableClientState(GL10_S.jc().GL_TEXTURE_COORD_ARRAY)
        Self.glUtil_OpenGLESGL11VBOImage_t.position(Self.regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage, 0)
        gl_l.glTexCoordPointer(2, GL10_S.jc().GL_FLOAT, 0, Self.regionTextureVertexFloatBuffer_OpenGLESGL11VBOImage)
        gl_l.glDrawArrays(GL10_S.jc().GL_TRIANGLE_STRIP, 0, 4)
        gl_l.glDisableClientState(GL10_S.jc().GL_VERTEX_ARRAY)
        gl_l.glDisableClientState(GL10_S.jc().GL_TEXTURE_COORD_ARRAY)
        gl_l.glDisable(GL10_S.jc().GL_TEXTURE_2D)
    End Method
    

    Method draw(gl_l:GL10, x:Int, y:Int, z:Int)
        Self.regionRectangleFloatArray[0] = Float(x)
        Self.regionRectangleFloatArray[7] = Float((DisplayInfoSingleton_S.getInstance().getLastHeight() - y))
        Self.regionRectangleFloatArray[1] = Self.regionRectangleFloatArray[7] - Float(Self.getHeight())
        Self.regionRectangleFloatArray[3] = Float((x + Self.getWidth()))
        Self.regionRectangleFloatArray[4] = Self.regionRectangleFloatArray[1]
        Self.regionRectangleFloatArray[6] = Float(x)
        Self.regionRectangleFloatArray[9] = Self.regionRectangleFloatArray[3]
        Self.regionRectangleFloatArray[10] = Self.regionRectangleFloatArray[7]
        Self.glUtil_OpenGLESGL11VBOImage_t.position(Self.regionRectangleVertexFloatBuffer, 0)
        gl_l.glVertexPointer(3, GL10_S.jc().GL_FLOAT, 0, Self.regionRectangleVertexFloatBuffer)
        gl_l.glEnableClientState(GL10_S.jc().GL_VERTEX_ARRAY)
        gl_l.glEnable(GL10_S.jc().GL_TEXTURE_2D)
        gl_l.glBindTexture(GL10_S.jc().GL_TEXTURE_2D, Self.openGLESImageProperties_t.textureID)
        gl_l.glEnableClientState(GL10_S.jc().GL_TEXTURE_COORD_ARRAY)
        Self.glUtil_OpenGLESGL11VBOImage_t.position(Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage, 0)
        gl_l.glTexCoordPointer(2, GL10_S.jc().GL_FLOAT, 0, Self.textureVertexFloatBuffer_OpenGLESGL11VBOImage)
        gl_l.glDrawArrays(GL10_S.jc().GL_TRIANGLE_STRIP, 0, 4)
        gl_l.glDisableClientState(GL10_S.jc().GL_VERTEX_ARRAY)
        gl_l.glDisableClientState(GL10_S.jc().GL_TEXTURE_COORD_ARRAY)
        gl_l.glDisable(GL10_S.jc().GL_TEXTURE_2D)
    End Method
End Type

Type OpenGLESGL11VBOImage_S
    Global jinst:OpenGLESGL11VBOImage_S

    Function jc:OpenGLESGL11VBOImage_S()
        If jinst = Null Then
            jinst = New OpenGLESGL11VBOImage_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

