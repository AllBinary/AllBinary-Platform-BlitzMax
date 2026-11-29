' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageUtil ImageJ2SEUtil BufferedImage Image Graphics2D JMath

Type ImageJ2SERotationUtil Extends JObject
    Field imageUtil_ImageJ2SERotationUtil_t:ImageUtil
    Field imageJ2SEUtil_ImageJ2SERotationUtil_t:ImageJ2SEUtil
    Field TWO_PIE_ImageJ2SERotationUtil:Double

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageJ2SERotationUtil()
        Self.imageUtil_ImageJ2SERotationUtil_t = ImageUtil_S.getInstance()
        Self.imageJ2SEUtil_ImageJ2SERotationUtil_t = ImageJ2SEUtil_S.getInstance()
        Self.TWO_PIE_ImageJ2SERotationUtil = 2.0:Double * JMath_S.jc().PI_
    End Method
    

    Method jinit_ImageJ2SERotationUtil:ImageJ2SERotationUtil()
        Self.jfields_ImageJ2SERotationUtil()
        Return Self
    End Method
    

    Method getRotatedImage:BufferedImage(bufferedImage_l:Image, totalAngle:Int)
        Return Self.getRotatedImageRadians(bufferedImage_l, (Self.TWO_PIE_ImageJ2SERotationUtil * Double(totalAngle)) / 360.0:Double)
    End Method
    

    Method getRotatedImageRadians:BufferedImage(bufferedImage_l:Image, radians:Double)
        Local newBufferedImage:BufferedImage = Self.imageUtil_ImageJ2SERotationUtil_t.create(bufferedImage_l.getWidth(Null), bufferedImage_l.getHeight(Null))
        Return Self.drawRotatedImageRadians(bufferedImage_l, newBufferedImage, newBufferedImage.createGraphics(), radians)
    End Method
    

    Method drawRotatedImageRadians:BufferedImage(bufferedImage_l:Image, newBufferedImage:BufferedImage, g:Graphics2D, radians:Double)
        g.rotate(radians, newBufferedImage.getWidth(Null) / 2, newBufferedImage.getHeight(Null) / 2)
        g.drawImage(bufferedImage_l, 0, 0, bufferedImage_l.getWidth(Null), bufferedImage_l.getHeight(Null), Null)
        g.dispose()
        Return newBufferedImage
    End Method
    

    Method rotateImage:BufferedImage(bufferedImage_l:Image, newBufferedImage:BufferedImage, totalAngle:Int)
        Local g:Graphics2D = newBufferedImage.createGraphics()
        g.setBackground(Self.imageJ2SEUtil_ImageJ2SERotationUtil_t.TRANSPARENT_COLOR)
        g.clearRect(0, 0, newBufferedImage.getWidth(), newBufferedImage.getHeight())
        Return Self.drawRotatedImageRadians(bufferedImage_l, newBufferedImage, g, (Self.TWO_PIE_ImageJ2SERotationUtil * Double(totalAngle)) / 360.0:Double)
    End Method
    

    Method createRotatedImage:BufferedImage(bufferedImage_l:Image, newBufferedImage:BufferedImage, totalAngle:Int)
        Local g:Graphics2D = newBufferedImage.createGraphics()
        Return Self.drawRotatedImageRadians(bufferedImage_l, newBufferedImage, g, (Self.TWO_PIE_ImageJ2SERotationUtil * Double(totalAngle)) / 360.0:Double)
    End Method
    

    Method getRotatedImages:BufferedImage[](bufferedImage_l:Image, numberOfFrames:Int, totalAngle:Int)
        Local bufferedImageArray:BufferedImage[] = New BufferedImage[numberOfFrames]
        Local arc:Double = ((Self.TWO_PIE_ImageJ2SERotationUtil) * Double(totalAngle)) / 360.0:Double
        Local size:Int = bufferedImageArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local radians:Double = (arc / Double(size)) * Double(index)
            bufferedImageArray[index] = Self.getRotatedImageRadians(bufferedImage_l, radians)
                index :+ 1
            Wend
        End If
        Return bufferedImageArray
    End Method
    

    Method createSpriteImage:BufferedImage(bufferedImageArray:BufferedImage[])
        Local columns:Int = 9
        Local rows:Int = 0
        Local size:Int = bufferedImageArray.Length
        If size < columns Then
            columns = size
        End If
        rows = (size / columns)
        If (size Mod columns) <> 0 Then
            rows :+ 1
        End If
        Local firstBufferedImage:BufferedImage = bufferedImageArray[0]
        Local bufferedImage_l:BufferedImage = Self.imageUtil_ImageJ2SERotationUtil_t.create(firstBufferedImage.getWidth(Null) * columns, firstBufferedImage.getHeight(Null) * rows)
        Local g:Graphics2D = bufferedImage_l.createGraphics()
        Local columnIndex:Int = 0
        Local rowIndex:Int = 0
        Local nextBufferedImage:BufferedImage
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            If ((index / 9) <> 0) And ((index Mod 9) = 0) Then
                rowIndex :+ 1
                columnIndex = 0
            End If
            nextBufferedImage = bufferedImageArray[index]
            g.drawImage(nextBufferedImage, nextBufferedImage.getWidth(Null) * columnIndex, nextBufferedImage.getHeight(Null) * rowIndex, nextBufferedImage.getWidth(Null), nextBufferedImage.getHeight(Null), Null)
            columnIndex :+ 1
                index :+ 1
            Wend
        End If
        g.dispose()
        Return bufferedImage_l
    End Method
End Type

Type ImageJ2SERotationUtil_S
    Global jinst:ImageJ2SERotationUtil_S
    Field instance:ImageJ2SERotationUtil

    Function jc:ImageJ2SERotationUtil_S()
        If jinst = Null Then
            jinst = New ImageJ2SERotationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageJ2SERotationUtil.jinit_ImageJ2SERotationUtil()
    End Method
    

    Function getInstance:ImageJ2SERotationUtil()
        Return ImageJ2SERotationUtil_S.jc().instance
    End Function
End Type

