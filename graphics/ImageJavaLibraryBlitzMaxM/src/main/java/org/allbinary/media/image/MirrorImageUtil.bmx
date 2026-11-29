' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil ImageUtil BufferedImage Graphics2D AffineTransform AffineTransformOp

Type MirrorImageUtil Extends JObject
    Field logUtil_t:LogUtil
    Field imageUtil_MirrorImageUtil_t:ImageUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MirrorImageUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.imageUtil_MirrorImageUtil_t = ImageUtil_S.getInstance()
    End Method
    

    Method jinit_MirrorImageUtil:MirrorImageUtil()
        Self.jfields_MirrorImageUtil()
        Return Self
    End Method
    

    Method getImage:BufferedImage(bufferedImage_l:BufferedImage, verticle:Int, horizontal:Int)
        Self.logUtil_t.putF("Starting", Self, "getImage")
        Local newBufferedImage:BufferedImage = Self.imageUtil_MirrorImageUtil_t.create(bufferedImage_l.getWidth(Null), bufferedImage_l.getHeight(Null))
        Local g:Graphics2D = newBufferedImage.createGraphics()
        If verticle Then
            Local tx:AffineTransform = AffineTransform_S.getScaleInstance(1, -1)
            tx.translate(0, -bufferedImage_l.getHeight(Null))
            Local op:AffineTransformOp = New AffineTransformOp.jinit_AffineTransformOp(tx, AffineTransformOp_S.jc().TYPE_NEAREST_NEIGHBOR)
            bufferedImage_l = op.filter(bufferedImage_l, Null)
        End If
        If horizontal Then
            Local tx:AffineTransform = AffineTransform_S.getScaleInstance(-1, 1)
            tx.translate(-bufferedImage_l.getWidth(Null), 0)
            Local op:AffineTransformOp = New AffineTransformOp.jinit_AffineTransformOp(tx, AffineTransformOp_S.jc().TYPE_NEAREST_NEIGHBOR)
            bufferedImage_l = op.filter(bufferedImage_l, Null)
        End If
        g.drawImage(bufferedImage_l, 0, 0, bufferedImage_l.getWidth(Null), bufferedImage_l.getHeight(Null), Null)
        g.dispose()
        Return newBufferedImage
    End Method
    

    Method getImages:BufferedImage[](bufferedImage_l:BufferedImage, verticle:Int, horizontal:Int)
        Local width:Int = bufferedImage_l.getWidth()
        Local height:Int = bufferedImage_l.getHeight()
        Local cellHeight:Int = height
        Local cellWidth:Int = height
        Local numberOfFramesPerOrientation:Int = width / cellWidth
        Local numberOfFrames:Int = numberOfFramesPerOrientation
        If verticle Then
            numberOfFrames :* 2
        End If
        If horizontal Then
            numberOfFrames :* 2
        End If
        Self.logUtil_t.putF((("numberOfFramesPerOrientation: " + String(numberOfFramesPerOrientation)) + " numberOfFrames: ") + String(numberOfFrames), Self, "getImages")
        Local bufferedImageArray:BufferedImage[] = New BufferedImage[numberOfFrames]
        Local y:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < numberOfFramesPerOrientation
            Local x:Int = index * cellWidth
            bufferedImageArray[index] = bufferedImage_l.getSubimage(x, y, cellWidth, cellHeight)
                index :+ 1
            Wend
        End If
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < numberOfFramesPerOrientation
            bufferedImageArray[index + numberOfFramesPerOrientation] = Self.getImage(bufferedImageArray[index], verticle, horizontal)
                index :+ 1
            Wend
        End If
        Return bufferedImageArray
    End Method
End Type

Type MirrorImageUtil_S
    Global jinst:MirrorImageUtil_S
    Field instance:MirrorImageUtil

    Function jc:MirrorImageUtil_S()
        If jinst = Null Then
            jinst = New MirrorImageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MirrorImageUtil.jinit_MirrorImageUtil()
    End Method
    

    Function getInstance:MirrorImageUtil()
        Return MirrorImageUtil_S.jc().instance
    End Function
End Type

