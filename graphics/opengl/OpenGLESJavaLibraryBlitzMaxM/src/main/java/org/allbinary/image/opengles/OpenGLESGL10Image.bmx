' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLESImage ByteBuffer ByteOrder FloatBuffer OpenGLESImageDraw GLUtil DisplayInfoSingleton OpenGLESImageProperties OpenGLESImageProcessor GL10 Image PlatformBitmapBaseFactory PlatformTextureBaseFactory OpenGLLogUtil GL

Type OpenGLESGL10Image Extends OpenGLESImage
    Field textureVertexFloatBuffer_OpenGLESGL10Image:FloatBuffer
    Field realOpenGLESImageDraw_OpenGLESGL10Image:OpenGLESImageDraw
    Field openGLESImageDraw_OpenGLESGL10Image_t:OpenGLESImageDraw

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESGL10Image()
        Self.textureVertexFloatBuffer_OpenGLESGL10Image = ByteBuffer_S.allocateDirect((4 * 4) * 2).order(ByteOrder_S.nativeOrder()).asFloatBuffer()
        Self.realOpenGLESImageDraw_OpenGLESGL10Image = New OpenGLESGL10Image_j1.jinit_OpenGLESGL10Image_j1(Self)
        Self.openGLESImageDraw_OpenGLESGL10Image_t = OpenGLESImageDraw_S.getInstance()
    End Method
    

    Method jinit_OpenGLESGL10Image:OpenGLESGL10Image(image_l:Image, bitmapFactory:PlatformBitmapBaseFactory, textureFactory:PlatformTextureBaseFactory)
        Self.jinit_OpenGLESImage(image_l, bitmapFactory, textureFactory)
        Self.jfields_OpenGLESGL10Image()
        Self.initVertices()
        Return Self
    End Method
    

    Method initVertices()
        Self.textureVertexFloatBuffer_OpenGLESGL10Image.put(0.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL10Image.put(1.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL10Image.put(1.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL10Image.put(1.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL10Image.put(0.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL10Image.put(0.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL10Image.put(1.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL10Image.put(0.0:Float)
        Self.textureVertexFloatBuffer_OpenGLESGL10Image.rewind()
    End Method
    

    Method set(gl_l:GL)
        Local gl10_l:GL10 = GL10(gl_l)
        If Super.initTexture(gl10_l) Then
            Self.textureFactory.load(gl10_l, GL10_S.jc().GL_TEXTURE_2D, 0, Self, 0, True)
            gl10_l.glDisable(GL10_S.jc().GL_TEXTURE_2D)
            Self.openGLESImageDraw_OpenGLESGL10Image_t = Self.realOpenGLESImageDraw_OpenGLESGL10Image
            OpenGLLogUtil_S.getInstance().logError(gl10_l, Self)
        End If
    End Method
    

    Method drawRegion(gl_l:GL10, viewHeight:Int, x_src:Float, y_src:Float, width:Float, height:Float, x:Int, y:Int, z:Int)
        Self.openGLESImageDraw_OpenGLESGL10Image_t.drawRegion(gl_l, viewHeight, x_src, y_src, width, height, x, y, z)
    End Method
    

    Method draw(gl_l:GL10, x:Int, y:Int, z:Int)
        Self.openGLESImageDraw_OpenGLESGL10Image_t.draw(gl_l, x, y, z)
    End Method
End Type

Type OpenGLESGL10Image_S
    Global jinst:OpenGLESGL10Image_S

    Function jc:OpenGLESGL10Image_S()
        If jinst = Null Then
            jinst = New OpenGLESGL10Image_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type OpenGLESGL10Image_j1 Extends OpenGLESImageDraw
    Field jouter:OpenGLESGL10Image
    Field glUtil_l:GLUtil
    Field displayInfoSingleton_l:DisplayInfoSingleton
    Field textureVertexFloatBuffer:FloatBuffer
    Field regionTextureRectangleFloatArray:Float[]
    Field regionTextureVertexFloatBuffer:FloatBuffer
    Field regionRectangleFloatArray:Float[]
    Field regionRectangleVertexFloatBuffer:FloatBuffer
    Field openGLESImageProperties_l:OpenGLESImageProperties

    Method jinit_OpenGLESGL10Image_j1:OpenGLESGL10Image_j1(jouter:OpenGLESGL10Image)
        Self.jouter = jouter
        Self.jinit_OpenGLESImageDraw()
        Self.glUtil_l = GLUtil_S.getInstance()
        Self.displayInfoSingleton_l = DisplayInfoSingleton_S.getInstance()
        Self.textureVertexFloatBuffer = Self.jouter.textureVertexFloatBuffer_OpenGLESGL10Image
        Self.regionTextureRectangleFloatArray = New Float[8]
        Self.regionTextureVertexFloatBuffer = ByteBuffer_S.allocateDirect((4 * 4) * 2).order(ByteOrder_S.nativeOrder()).asFloatBuffer()
        Self.regionRectangleFloatArray = [Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float), Float(0.0:Float)]
        Self.regionRectangleVertexFloatBuffer = ByteBuffer_S.allocateDirect((4 * 4) * 3).order(ByteOrder_S.nativeOrder()).asFloatBuffer()
        Self.openGLESImageProperties_l = Self.jouter.openGLESImageProperties_t
        Return Self
    End Method


        Method drawRegion(gl_l:GL10, viewHeight:Int, x_src:Float, y_src:Float, width:Float, height:Float, x:Int, y:Int, z:Int)
            Local imageWidth:Int = Self.jouter.getWidth()
            Local imageHeight:Int = Self.jouter.getHeight()
            Self.regionRectangleFloatArray[7] = Float(viewHeight)
            Self.regionRectangleFloatArray[1] = Self.regionRectangleFloatArray[7] - height
            Self.regionRectangleFloatArray[3] = width
            Self.regionRectangleFloatArray[4] = Self.regionRectangleFloatArray[1]
            Self.regionRectangleFloatArray[9] = Self.regionRectangleFloatArray[3]
            Self.regionRectangleFloatArray[10] = Self.regionRectangleFloatArray[7]
            Self.regionTextureRectangleFloatArray[0] = x_src / imageWidth
            Self.regionTextureRectangleFloatArray[1] = (y_src + height) / imageHeight
            Self.regionTextureRectangleFloatArray[2] = (x_src + width) / imageWidth
            Self.regionTextureRectangleFloatArray[3] = Self.regionTextureRectangleFloatArray[1]
            Self.regionTextureRectangleFloatArray[4] = Self.regionTextureRectangleFloatArray[0]
            Self.regionTextureRectangleFloatArray[5] = y_src / imageHeight
            Self.regionTextureRectangleFloatArray[6] = Self.regionTextureRectangleFloatArray[2]
            Self.regionTextureRectangleFloatArray[7] = Self.regionTextureRectangleFloatArray[5]
            Local u_center:Float = (Self.regionTextureRectangleFloatArray[0] + Self.regionTextureRectangleFloatArray[2]) / 2.0:Float
            Local v_center:Float = (Self.regionTextureRectangleFloatArray[5] + Self.regionTextureRectangleFloatArray[1]) / 2.0:Float
            Self.glUtil.rotateUVs(Self.regionTextureRectangleFloatArray, Float(-Self.openGLESImageProperties_t.angle), u_center, v_center)
            gl_l.glPushMatrix()
            Local imageProcessor:OpenGLESImageProcessor = Self.jouter.imageProcessor
            Self.jouter.openGLESImageTranslate_t.translate(gl_l, Self.jouter, Float(x), Float(-y))
            imageProcessor.scale(gl_l, Self.openGLESImageProperties_t.scaleX, Self.openGLESImageProperties_t.scaleY)
            imageProcessor.colorMask(gl_l, Self.openGLESImageProperties_t.redf, Self.openGLESImageProperties_t.greenf, Self.openGLESImageProperties_t.bluef, Self.openGLESImageProperties_t.alphaf)
            Self.jouter.openGLESImageTranslate_t.translate2(gl_l, Self.jouter)
            Self.regionRectangleVertexFloatBuffer.put(Self.regionRectangleFloatArray)
            Self.glUtil.position(Self.regionRectangleVertexFloatBuffer, 0)
            gl_l.glVertexPointer(3, GL10_S.jc().GL_FLOAT, 0, Self.regionRectangleVertexFloatBuffer)
            gl_l.glEnableClientState(GL10_S.jc().GL_VERTEX_ARRAY)
            gl_l.glEnable(GL10_S.jc().GL_TEXTURE_2D)
            gl_l.glBindTexture(GL10_S.jc().GL_TEXTURE_2D, Self.openGLESImageProperties_t.textureID)
            gl_l.glEnableClientState(GL10_S.jc().GL_TEXTURE_COORD_ARRAY)
            Self.regionTextureVertexFloatBuffer.put(Self.regionTextureRectangleFloatArray)
            Self.glUtil.position(Self.regionTextureVertexFloatBuffer, 0)
            gl_l.glTexCoordPointer(2, GL10_S.jc().GL_FLOAT, 0, Self.regionTextureVertexFloatBuffer)
            gl_l.glDrawArrays(GL10_S.jc().GL_TRIANGLE_STRIP, 0, 4)
            gl_l.glDisableClientState(GL10_S.jc().GL_VERTEX_ARRAY)
            gl_l.glDisableClientState(GL10_S.jc().GL_TEXTURE_COORD_ARRAY)
            gl_l.glDisable(GL10_S.jc().GL_TEXTURE_2D)
            gl_l.glPopMatrix()
        End Method


        Method draw(gl_l:GL10, x:Int, y:Int, z:Int)
            Local width:Int = Self.jouter.getWidth()
            Local height:Int = Self.jouter.getHeight()
            Self.regionRectangleFloatArray[7] = Float(Self.displayInfoSingleton.getLastHeight())
            Self.regionRectangleFloatArray[1] = Self.regionRectangleFloatArray[7] - height
            Self.regionRectangleFloatArray[3] = Float(width)
            Self.regionRectangleFloatArray[4] = Self.regionRectangleFloatArray[1]
            Self.regionRectangleFloatArray[9] = Self.regionRectangleFloatArray[3]
            Self.regionRectangleFloatArray[10] = Self.regionRectangleFloatArray[7]
            Self.regionTextureRectangleFloatArray[0] = 0.0:Float
            Self.regionTextureRectangleFloatArray[1] = 1.0:Float
            Self.regionTextureRectangleFloatArray[2] = 1.0:Float
            Self.regionTextureRectangleFloatArray[3] = 1.0:Float
            Self.regionTextureRectangleFloatArray[4] = 0.0:Float
            Self.regionTextureRectangleFloatArray[5] = 0.0:Float
            Self.regionTextureRectangleFloatArray[6] = 1.0:Float
            Self.regionTextureRectangleFloatArray[7] = 0.0:Float
            gl_l.glPushMatrix()
            Self.jouter.openGLESImageTranslate_t.translate(gl_l, Self.jouter, Float(x), Float(-y))
            Local imageProcessor:OpenGLESImageProcessor = Self.jouter.imageProcessor
            imageProcessor.scale(gl_l, Self.openGLESImageProperties_t.scaleX, Self.openGLESImageProperties_t.scaleY)
            imageProcessor.colorMask(gl_l, Self.openGLESImageProperties_t.redf, Self.openGLESImageProperties_t.greenf, Self.openGLESImageProperties_t.bluef, Self.openGLESImageProperties_t.alphaf)
            Self.jouter.openGLESImageTranslate_t.translate2(gl_l, Self.jouter)
            Self.regionRectangleVertexFloatBuffer.put(Self.regionRectangleFloatArray)
            Self.glUtil.position(Self.regionRectangleVertexFloatBuffer, 0)
            gl_l.glVertexPointer(3, GL10_S.jc().GL_FLOAT, 0, Self.regionRectangleVertexFloatBuffer)
            gl_l.glEnableClientState(GL10_S.jc().GL_VERTEX_ARRAY)
            gl_l.glEnable(GL10_S.jc().GL_TEXTURE_2D)
            gl_l.glBindTexture(GL10_S.jc().GL_TEXTURE_2D, Self.openGLESImageProperties_t.textureID)
            gl_l.glEnableClientState(GL10_S.jc().GL_TEXTURE_COORD_ARRAY)
            Self.glUtil.rotateUVs(Self.regionTextureRectangleFloatArray, Float(-Self.openGLESImageProperties_t.angle), 0.5:Float, 0.5:Float)
            Self.glUtil.position(Self.textureVertexFloatBuffer_OpenGLESGL10Image, 0)
            Self.textureVertexFloatBuffer_OpenGLESGL10Image.put(Self.regionTextureRectangleFloatArray)
            Self.glUtil.position(Self.textureVertexFloatBuffer_OpenGLESGL10Image, 0)
            gl_l.glTexCoordPointer(2, GL10_S.jc().GL_FLOAT, 0, Self.textureVertexFloatBuffer_OpenGLESGL10Image)
            gl_l.glDrawArrays(GL10_S.jc().GL_TRIANGLE_STRIP, 0, 4)
            gl_l.glDisableClientState(GL10_S.jc().GL_VERTEX_ARRAY)
            gl_l.glDisableClientState(GL10_S.jc().GL_TEXTURE_COORD_ARRAY)
            gl_l.glDisable(GL10_S.jc().GL_TEXTURE_2D)
            gl_l.glPopMatrix()
        End Method
End Type

