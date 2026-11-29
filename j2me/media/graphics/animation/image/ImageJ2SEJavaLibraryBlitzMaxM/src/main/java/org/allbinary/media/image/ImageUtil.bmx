' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses CommonStrings CommonSeps GraphicsEnvironment GraphicsDevice GraphicsConfiguration Transparency BufferedImage Exception AffineTransform Graphics2D MicroemuJ2SEImmutableImage MicroemuJ2SEMutableImage Image CommonLabels StringMaker

Type ImageUtil Extends JObject
    Field commonStrings_ImageUtil_t:CommonStrings
    Field commonSeps_ImageUtil_t:CommonSeps
    Field IIOIMAGE_POOL_NAME_ImageUtil:String
    Field CREATE_BUFFERED_IMAGE_ImageUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageUtil()
        Self.commonStrings_ImageUtil_t = CommonStrings_S.getInstance()
        Self.commonSeps_ImageUtil_t = CommonSeps_S.getInstance()
        Self.IIOIMAGE_POOL_NAME_ImageUtil = "IIOIMAGE_POOL_NAME"
        Self.CREATE_BUFFERED_IMAGE_ImageUtil = "createBufferedImage"
    End Method
    

    Method jinit_ImageUtil:ImageUtil()
        Self.jfields_ImageUtil()
        Return Self
    End Method
    

    Method getDefaultConfiguration:GraphicsConfiguration()
        Local ge:GraphicsEnvironment = GraphicsEnvironment_S.getLocalGraphicsEnvironment()
        Local gd:GraphicsDevice = ge.getDefaultScreenDevice()
        Return gd.getDefaultConfiguration()
    End Method
    

    Method create:BufferedImage(width:Int, height:Int)
        Local graphicsConfiguration_l:GraphicsConfiguration = Self.getDefaultConfiguration()
        Return graphicsConfiguration_l.createCompatibleImage(width, height, Transparency_S.jc().TRANSLUCENT)
    End Method
    

    Method createBufferedImageForResize:BufferedImage[](bufferedImageArray:BufferedImage[], percent:Int, scale:Int)
        Local size:Int = bufferedImageArray.Length
        Local scaledBufferedImageArray:BufferedImage[] = New BufferedImage[size]
        Local bufferedImage_l:BufferedImage
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            bufferedImage_l = bufferedImageArray[index]
            Local newWidth:Int = ((bufferedImage_l.getWidth() * percent) / 100)
            Local newHeight:Int = ((bufferedImage_l.getHeight() * percent) / 100)
            scaledBufferedImageArray[index] = Self.createBufferedImage(bufferedImage_l, newWidth, newHeight, scale)
                index :+ 1
            Wend
        End If
        Return scaledBufferedImageArray
    End Method
    

    Method createBufferedImage2:BufferedImage[](bufferedImageArray:BufferedImage[], percent:Float, scale:Int)
        Local size:Int = bufferedImageArray.Length
        Local scaledBufferedImageArray:BufferedImage[] = New BufferedImage[size]
        Local bufferedImage_l:BufferedImage
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            bufferedImage_l = bufferedImageArray[index]
            Local newWidth:Int = JR.d2i((Float(bufferedImage_l.getWidth()) * percent))
            Local newHeight:Int = JR.d2i((Float(bufferedImage_l.getHeight()) * percent))
            scaledBufferedImageArray[index] = Self.createBufferedImage(bufferedImage_l, newWidth, newHeight, scale)
                index :+ 1
            Wend
        End If
        Return scaledBufferedImageArray
    End Method
    

    Method createBufferedImage3:BufferedImage[](bufferedImageArray:BufferedImage[], width:Int, height:Int, scale:Int)
        Local size:Int = bufferedImageArray.Length
        Local scaledBufferedImageArray:BufferedImage[] = New BufferedImage[size]
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            scaledBufferedImageArray[index] = Self.createBufferedImage(bufferedImageArray[index], width, height, scale)
                index :+ 1
            Wend
        End If
        Return scaledBufferedImageArray
    End Method
    

    Method createBufferedImageForSave:BufferedImage(bufferedImage_l:BufferedImage, newWidth:Int, newHeight:Int)
        Return Self.createBufferedImage(bufferedImage_l, newWidth, newHeight, True)
    End Method
    

    Method createBufferedImage:BufferedImage(bufferedImage_l:BufferedImage, newWidth:Int, newHeight:Int, scale:Int)
        Return Self.createBufferedImageAllowTranslate(bufferedImage_l, newWidth, newHeight, scale, False)
    End Method
    

    Method createBufferedImageAllowTranslate:BufferedImage(bufferedImage_l:BufferedImage, newWidth:Int, newHeight:Int, scale:Int, allowTranslate:Int)
        Local width:Double = Double(bufferedImage_l.getWidth())
        Local height:Double = Double(bufferedImage_l.getHeight())
        Local d_newWidth:Double = Double(newWidth)
        Local d_newHeight:Double = Double(newHeight)
        Local widthRatio:Double = d_newWidth / width
        Local heightRatio:Double = d_newHeight / height
        Local ratioX:Double = 1.0:Double
        Local ratioY:Double = 1.0:Double
        If scale Then
            ratioX = widthRatio
            ratioY = heightRatio
        End If
        Local affineTransform_l:AffineTransform = AffineTransform_S.getScaleInstance(ratioX, ratioY)
        If (Not scale) And allowTranslate Then
            Local dx:Double = (Double(newWidth) - width) / 2.0:Double
            Local dy:Double = (Double(newHeight) - height) / 2.0:Double
            affineTransform_l.translate(dx, dy)
        End If
        Local newBufferedImage:BufferedImage = New BufferedImage.jinit_BufferedImage(newWidth, newHeight, BufferedImage_S.jc().TYPE_INT_ARGB_PRE)
        Local graphics:Graphics2D = newBufferedImage.createGraphics()
        graphics.drawRenderedImage(bufferedImage_l, affineTransform_l)
        Return newBufferedImage
    End Method
    

    Method createBufferedImageWithLargerCanvas:BufferedImage(bufferedImage_l:BufferedImage, newWidth:Int, newHeight:Int)
        Local width:Double = Double(bufferedImage_l.getWidth())
        Local height:Double = Double(bufferedImage_l.getHeight())
        Local d_newWidth:Double = Double(newWidth)
        Local d_newHeight:Double = Double(newHeight)
        Local widthRatio:Double = d_newWidth / width
        Local heightRatio:Double = d_newHeight / height
        Local dx2:Int = JR.d2i((Double(newWidth) - width))
        Local dy2:Int = JR.d2i((Double(newHeight) - height))
        Local dx:Int = dx2 / 2
        Local dy:Int = dy2 / 2
        Local dx4:Int = dx2 / 4
        Local dy4:Int = dy2 / 4
        Local newBufferedImage:BufferedImage = New BufferedImage.jinit_BufferedImage(newWidth, newHeight, BufferedImage_S.jc().TYPE_INT_ARGB_PRE)
        Local graphics:Graphics2D = newBufferedImage.createGraphics()
        graphics.drawImage(bufferedImage_l, dx4, dy4, Null)
        Return newBufferedImage
    End Method
    

    Method convertToBufferedImage:BufferedImage(toolkitImage:Image)
        If toolkitImage = Null Then
            Return Null
        End If
        Local bufferedImage_l:BufferedImage = New BufferedImage.jinit_BufferedImage(toolkitImage.getWidth(Null), toolkitImage.getHeight(Null), BufferedImage_S.jc().TYPE_INT_ARGB)
        Local g2d:Graphics2D = bufferedImage_l.createGraphics()
        g2d.drawImage(toolkitImage, 0, 0, Null)
        g2d.dispose()
        Return bufferedImage_l
    End Method
    

    Method getBufferedImage:BufferedImage(image_l:Image)
        Local bufferedImage_l:BufferedImage
        If image_l.isMutable() Then
            Local j2seImage:MicroemuJ2SEMutableImage = MicroemuJ2SEMutableImage(image_l)
            bufferedImage_l = BufferedImage(j2seImage.getImage())
        Else
            Local j2seImage:MicroemuJ2SEImmutableImage = MicroemuJ2SEImmutableImage(image_l)
            bufferedImage_l = BufferedImage(j2seImage.getImage())
        End If
        Return bufferedImage_l
    End Method
    

    Method toString:String(bufferedImage_l:BufferedImage)
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(" BufferedImage -")
        stringBuffer.append(commonLabels_l.WIDTH_LABEL)
        stringBuffer.appendint(bufferedImage_l.getWidth())
        stringBuffer.append(commonLabels_l.HEIGHT_LABEL)
        stringBuffer.appendint(bufferedImage_l.getHeight())
        stringBuffer.append(" Type: ")
        stringBuffer.appendint(bufferedImage_l.getType())
        Return stringBuffer.toString()
    End Method
End Type

Type ImageUtil_S
    Global jinst:ImageUtil_S
    Field instance:ImageUtil

    Function jc:ImageUtil_S()
        If jinst = Null Then
            jinst = New ImageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageUtil.jinit_ImageUtil()
    End Method
    

    Function getInstance:ImageUtil()
        Return ImageUtil_S.jc().instance
    End Function
End Type

