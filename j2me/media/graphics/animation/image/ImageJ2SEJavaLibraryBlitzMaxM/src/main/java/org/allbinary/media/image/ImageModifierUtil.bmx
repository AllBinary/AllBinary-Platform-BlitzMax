' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageUtil BasicColor BufferedImage ColorModel Image WritableRaster ImageCreationUtil Anchor CommonStrings PreLogUtil Exception

Type ImageModifierUtil Extends JObject
    Field imageUtil_ImageModifierUtil_t:ImageUtil
    Field colorArray_ImageModifierUtil:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageModifierUtil()
        Self.imageUtil_ImageModifierUtil_t = ImageUtil_S.getInstance()
        Self.colorArray_ImageModifierUtil = New Int[1]
    End Method

    Method jinit_ImageModifierUtil:ImageModifierUtil()
        Self.jfields_ImageModifierUtil()
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
    End Method
    

    Method setColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
        Local newBufferedImage:BufferedImage = Self.imageUtil_ImageModifierUtil_t.getBufferedImage(image_l)
        Local r:Int = basicColor_l.red
        Local g:Int = basicColor_l.green
        Local b:Int = basicColor_l.blue
        Local width:Int = image_l.getWidth()
        Local height:Int = image_l.getHeight()
        Local colorModel_l:ColorModel
        Local dataElements:Object
        Local ax:Int = 0
        Local rx:Int = 0
        Local gx:Int = 0
        Local bx:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < width
            If 1 Then
                Local index2:Int = 0
                #jl2
                While index2 < height
                colorModel_l = newBufferedImage.getColorModel()
                dataElements = newBufferedImage.getRaster().getDataElements(index, index2, Null)
                ax = colorModel_l.getAlpha(dataElements)
                rx = colorModel_l.getRed(dataElements)
                gx = colorModel_l.getGreen(dataElements)
                bx = colorModel_l.getBlue(dataElements)
                If ((rx <> 0) Or (gx <> 0)) Or (bx <> 0) Then
                    newBufferedImage.setRGB(index, index2, (((ax Shl 24) | (r Shl 16)) | (g Shl 8)) | (b))
                End If
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method changeColor(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, basicColor_l:BasicColor)
        Local newBufferedImage:BufferedImage = Self.imageUtil_ImageModifierUtil_t.getBufferedImage(image_l)
        Local MAX:Float = 255.0:Float
        Local r:Float = (Float(basicColor_l.red)) / MAX
        Local g:Float = (Float(basicColor_l.green)) / MAX
        Local b:Float = (Float(basicColor_l.blue)) / MAX
        Local width:Int = image_l.getWidth()
        Local height:Int = image_l.getHeight()
        Local colorModel_l:ColorModel
        Local dataElements:Object
        Local ax:Int = 0
        Local rx:Int = 0
        Local gx:Int = 0
        Local bx:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < width
            If 1 Then
                Local index2:Int = 0
                #jl4
                While index2 < height
                colorModel_l = newBufferedImage.getColorModel()
                dataElements = newBufferedImage.getRaster().getDataElements(index, index2, Null)
                ax = colorModel_l.getAlpha(dataElements)
                rx = colorModel_l.getRed(dataElements)
                gx = colorModel_l.getGreen(dataElements)
                bx = colorModel_l.getBlue(dataElements)
                rx = JR.d2i((rx * r))
                gx = JR.d2i((gx * g))
                bx = JR.d2i((bx * b))
                newBufferedImage.setRGB(index, index2, (((ax Shl 24) | (rx Shl 16)) | (gx Shl 8)) | (bx))
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method setAlpha(unusedOriginalImage:Image, image_l:Image, imageIndex:Int, alphaInt:Int)
        Local alpha:Int = JR.toByte(Int(alphaInt))
        Local newBufferedImage:BufferedImage = Self.imageUtil_ImageModifierUtil_t.getBufferedImage(image_l)
        Local width:Int = image_l.getWidth()
        Local height:Int = image_l.getHeight()
        Local raster:WritableRaster = newBufferedImage.getAlphaRaster()
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < width
            If 1 Then
                Local index2:Int = 0
                #jl6
                While index2 < height
                raster.getPixel(index, index2, Self.colorArray_ImageModifierUtil)
                Self.colorArray_ImageModifierUtil[0] = alpha & Self.colorArray_ImageModifierUtil[0]
                raster.setPixel(index, index2, Self.colorArray_ImageModifierUtil)
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method getImageArray:Image[](originalImageArray:Image[])
        Try
            Local newImageArray:Image[] = New Image[originalImageArray.Length]
            Local size:Int = newImageArray.Length
            Local originalImage:Image
            If 1 Then
                Local index:Int = 0
                #jl7
                While index < size
                originalImage = originalImageArray[index]
                Local image_l:Image = ImageCreationUtil_S.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight())
                image_l.getGraphics().drawImage(originalImage, 0, 0, Anchor_S.jc().TOP_LEFT)
                newImageArray[index] = image_l
                    index :+ 1
                Wend
            End If
            Return newImageArray
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION, Self, "getImageArray", e)
            Return originalImageArray
        End Try
        Return Null
    End Method
    

    Method handleImage(imageArray:Image[], index:Int, image_l:Image)
    End Method
    

    Method reset()
    End Method
End Type

Type ImageModifierUtil_S
    Global jinst:ImageModifierUtil_S
    Field instance:ImageModifierUtil

    Function jc:ImageModifierUtil_S()
        If jinst = Null Then
            jinst = New ImageModifierUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageModifierUtil.jinit_ImageModifierUtil()
    End Method
    

    Function getInstanceOrCreate:ImageModifierUtil()
        Return ImageModifierUtil_S.jc().instance
    End Function
End Type

