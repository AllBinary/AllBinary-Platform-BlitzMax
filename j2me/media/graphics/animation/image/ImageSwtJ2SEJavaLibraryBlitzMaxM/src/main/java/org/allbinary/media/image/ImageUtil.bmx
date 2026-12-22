' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonStrings CommonSeps Exception MicroemuBareMain SwtDisplay SwtImage SwtImageData StringMaker SwtGC SwtTransform SwtSWT SwtCanvas SwtPaintListener SwtPaintEvent SwtComposite CommonLabels

Type ImageUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ImageUtil_t:CommonStrings
    Field commonSeps_ImageUtil_t:CommonSeps
    Field IIOIMAGE_POOL_NAME_ImageUtil:String
    Field CREATE_BUFFERED_IMAGE_ImageUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageUtil_t = CommonStrings_S.getInstance()
        Self.commonSeps_ImageUtil_t = CommonSeps_S.getInstance()
        Self.IIOIMAGE_POOL_NAME_ImageUtil = "IIOIMAGE_POOL_NAME"
        Self.CREATE_BUFFERED_IMAGE_ImageUtil = "createBufferedImage"
    End Method
    

    Method jinit_ImageUtil:ImageUtil()
        Self.jfields_ImageUtil()
        Try
            Self.logUtil_t.putF(Self.commonStrings_ImageUtil_t.START, Self, Self.commonStrings_ImageUtil_t.CONSTRUCTOR_t)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_ImageUtil_t.EXCEPTION_t, Self, Self.commonStrings_ImageUtil_t.CONSTRUCTOR_t, e)
        End Try
        Return Self
    End Method
    

    Method create:SwtImage(width:Int, height:Int)
        Local display_l:SwtDisplay = SwtDisplay(MicroemuBareMain_S.jc().shell_t.getDisplay())
        Return New SwtImage.jinit_SwtImage(display_l, width, height)
    End Method
    

    Method createBufferedImage:SwtImage[](bufferedImageArray:SwtImage[], percent:Int, scale:Int)
        Local size:Int = bufferedImageArray.Length
        Local scaledBufferedImageArray:SwtImage[] = New SwtImage[size]
        Local bufferedImage:SwtImage
        Local imageData_l:SwtImageData
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            bufferedImage = bufferedImageArray[index]
            imageData_l = bufferedImage.getImageData()
            Local newWidth:Int = ((imageData_l.width * percent) / 100)
            Local newHeight:Int = ((imageData_l.height * percent) / 100)
            scaledBufferedImageArray[index] = Self.createBufferedImage5(bufferedImage, newWidth, newHeight, scale)
                index :+ 1
            Wend
        End If
        Return scaledBufferedImageArray
    End Method
    

    Method createBufferedImage2:SwtImage[](bufferedImageArray:SwtImage[], percent:Float, scale:Int)
        Local size:Int = bufferedImageArray.Length
        Local scaledBufferedImageArray:SwtImage[] = New SwtImage[size]
        Local bufferedImage:SwtImage
        Local imageData_l:SwtImageData
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            bufferedImage = bufferedImageArray[index]
            imageData_l = bufferedImage.getImageData()
            Local newWidth:Int = JR.d2i((Float(imageData_l.width) * percent))
            Local newHeight:Int = JR.d2i((Float(imageData_l.height) * percent))
            scaledBufferedImageArray[index] = Self.createBufferedImage5(bufferedImage, newWidth, newHeight, scale)
                index :+ 1
            Wend
        End If
        Return scaledBufferedImageArray
    End Method
    

    Method createBufferedImage3:SwtImage[](bufferedImageArray:SwtImage[], width:Int, height:Int, scale:Int)
        Local size:Int = bufferedImageArray.Length
        Local scaledBufferedImageArray:SwtImage[] = New SwtImage[size]
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            scaledBufferedImageArray[index] = Self.createBufferedImage5(bufferedImageArray[index], width, height, scale)
                index :+ 1
            Wend
        End If
        Return scaledBufferedImageArray
    End Method
    

    Method createBufferedImage4:SwtImage(bufferedImage:SwtImage, newWidth:Int, newHeight:Int)
        Return Self.createBufferedImage5(bufferedImage, newWidth, newHeight, True)
    End Method
    

    Method createBufferedImage5:SwtImage(bufferedImage:SwtImage, newWidth:Int, newHeight:Int, scale:Int)
        Return Self.createBufferedImage6(bufferedImage, newWidth, newHeight, scale, False)
    End Method
    

    Method createBufferedImage6:SwtImage(bufferedImage:SwtImage, newWidth:Int, newHeight:Int, scale:Int, allowTranslate:Int)
        Local imageData_l:SwtImageData = bufferedImage.getImageData()
        Local width:Float = Float(imageData_l.width)
        Local height:Float = Float(imageData_l.height)
        Local d_newWidth:Float = Float(newWidth)
        Local d_newHeight:Float = Float(newHeight)
        Local widthRatio:Float = d_newWidth / width
        Local heightRatio:Float = d_newHeight / height
        Local ratioX:Float = 1.0:Float
        Local ratioY:Float = 1.0:Float
        If scale Then
            ratioX = widthRatio
            ratioY = heightRatio
        End If
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().appendfloat(width).append(Self.commonSeps_ImageUtil_t.FORWARD_SLASH).appendfloat(height).append(Self.commonSeps_ImageUtil_t.COLON).appendint(newWidth).append(Self.commonSeps_ImageUtil_t.FORWARD_SLASH).appendint(newHeight).append(Self.commonSeps_ImageUtil_t.COLON).appendfloat(widthRatio).append(Self.commonSeps_ImageUtil_t.FORWARD_SLASH).appendfloat(heightRatio).toString(), Self, Self.CREATE_BUFFERED_IMAGE_ImageUtil)
        Local dx:Float = 0.0:Float
        Local dy:Float = 0.0:Float
        If (Not scale) And allowTranslate Then
            dx = (Float(newWidth) - width) / 2.0:Float
            dy = (Float(newHeight) - height) / 2.0:Float
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Translate dx: ").appendfloat(dx).append(" dy: ").appendfloat(dy).toString(), Self, Self.CREATE_BUFFERED_IMAGE_ImageUtil)
        End If
        Local newBufferedImage:SwtImage = New SwtImage.jinit_SwtImage(MicroemuBareMain_S.jc().shell_t.getDisplay(), newWidth, newHeight)
        Local gc_l:SwtGC = New SwtGC.jinit_SwtGC(newBufferedImage)
        Local affineTransform:SwtTransform = New SwtTransform.jinit_SwtTransform(gc_l.getDevice())
        affineTransform.scale(ratioX, ratioY)
        affineTransform.translate(dx, dy)
        gc_l.setTransform(affineTransform)
        gc_l.setAntialias(SwtSWT_S.jc().ON)
        gc_l.setInterpolation(SwtSWT_S.jc().HIGH)
        Local jhaN99791:Int = bufferedImage.getBounds().width; gc_l.drawImage(bufferedImage, 0, 0, jhaN99791, bufferedImage.getBounds().height, 0, 0, newWidth, newHeight)
        gc_l.dispose()
        Return newBufferedImage
    End Method
    

    Method drawTransformedImage:SwtCanvas(image_l:SwtImage, parent:SwtComposite, dx:Int, dy:Int, width:Int, height:Int)
        Local imageCanvas:SwtCanvas = New SwtCanvas.jinit_SwtCanvas(parent, SwtSWT_S.jc().NONE_u4)
        imageCanvas.addPaintListener(New ImageUtil_j1.jinit_ImageUtil_j1(Self, dx, dy, image_l, width, height))
        Return imageCanvas
    End Method
    

    Method toString:String(bufferedImage:SwtImage)
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local imageData_l:SwtImageData = bufferedImage.getImageData()
        stringBuffer.append(" org.eclipse.swt.graphics.Image: ")
        stringBuffer.append(commonLabels_l.WIDTH_LABEL)
        stringBuffer.appendint(imageData_l.width)
        stringBuffer.append(commonLabels_l.HEIGHT_LABEL)
        stringBuffer.appendint(imageData_l.height)
        stringBuffer.append(" Type: ")
        stringBuffer.appendint(imageData_l.type_)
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

Type ImageUtil_j1 Extends JObject Implements SwtPaintListener
    Field jouter:ImageUtil
    Field dx:Int
    Field dy:Int
    Field image_l:SwtImage
    Field width:Int
    Field height:Int

    Method jinit_ImageUtil_j1:ImageUtil_j1(jouter:ImageUtil, dx:Int, dy:Int, image_l:SwtImage, width:Int, height:Int)
        Self.jouter = jouter
        Self.dx = dx
        Self.dy = dy
        Self.image_l = image_l
        Self.width = width
        Self.height = height
        Return Self
    End Method


            Method paintControl(event:SwtPaintEvent)
                Local gc_l:SwtGC = event.gc_t
                Local affineTransform:SwtTransform = New SwtTransform.jinit_SwtTransform(gc_l.getDevice())
                affineTransform.translate(Self.dx, Self.dy)
                gc_l.setAntialias(SwtSWT_S.jc().ON)
                gc_l.setInterpolation(SwtSWT_S.jc().HIGH)
                Local jhaN100425:Int = Self.image_l.getBounds().width; gc_l.drawImage(Self.image_l, 0, 0, jhaN100425, Self.image_l.getBounds().height, 0, 0, Self.width, Self.height)
            End Method
End Type

