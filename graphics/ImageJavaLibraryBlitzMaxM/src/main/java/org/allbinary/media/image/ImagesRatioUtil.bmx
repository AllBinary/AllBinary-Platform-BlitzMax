' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil ImageUtil BufferedImage Point CommonLabels Graphics2D Exception

Type ImagesRatioUtil Extends JObject
    Field logUtil_t:LogUtil
    Field imageUtil_ImagesRatioUtil_t:ImageUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImagesRatioUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.imageUtil_ImagesRatioUtil_t = ImageUtil_S.getInstance()
    End Method
    

    Method jinit_ImagesRatioUtil:ImagesRatioUtil()
        Self.jfields_ImagesRatioUtil()
        Return Self
    End Method
    

    Method isEqual:Int(bufferedImageArray:BufferedImage[], totalImages:Int)
        Local end_:Int = totalImages
        If bufferedImageArray.Length < totalImages Then
            end_ = bufferedImageArray.Length
        End If
        Local ratio:Double = (Double(bufferedImageArray[0].getWidth()) / Double(bufferedImageArray[0].getHeight()))
        If 1 Then
            Local index:Int = 1
            #jl1
            While index < end_
            If ratio <> (Double(bufferedImageArray[index].getWidth()) / Double(bufferedImageArray[index].getHeight())) Then
                Return False
            End If
                index :+ 1
            Wend
        End If
        Return True
    End Method
    

    Method getAverage:Double(bufferedImageArray:BufferedImage[], totalImages:Int)
        Local ratio:Double = 0.0:Double
        Local end_:Int = totalImages
        If bufferedImageArray.Length < totalImages Then
            end_ = bufferedImageArray.Length
        End If
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < end_
            ratio :+ (Double(bufferedImageArray[index].getWidth()) / Double(bufferedImageArray[index].getHeight()))
                index :+ 1
            Wend
        End If
        Return (ratio / Double(end_))
    End Method
    

    Method fudge:BufferedImage(bufferedImage_l:BufferedImage, ratio:Double)
        Local imageRatio:Double = (Double(bufferedImage_l.getWidth()) / Double(bufferedImage_l.getHeight()))
        Local point_l:Point = New Point.jinit_Point()
        Local newHeight:Int = bufferedImage_l.getHeight()
        Local newWidth:Int = bufferedImage_l.getWidth()
        If ratio > imageRatio Then
            newWidth = JR.d2i((Double(bufferedImage_l.getHeight()) * ratio))
            point_l.x = (newWidth - bufferedImage_l.getWidth()) / 2
        Else
            newHeight = JR.d2i((Double(bufferedImage_l.getWidth()) / ratio))
            point_l.y = (newHeight - bufferedImage_l.getHeight()) / 2
        End If
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Self.logUtil_t.putF(((((((((commonLabels_l.WIDTH_LABEL + String(bufferedImage_l.getWidth())) + " newWidth: ") + String(newWidth)) + commonLabels_l.HEIGHT_LABEL) + String(bufferedImage_l.getHeight())) + " newHeight: ") + String(newHeight)) + " needed ratio: ") + JR.dstr((Double(newWidth) / Double(newHeight))), Self, "fudge")
        Local newBufferedImage:BufferedImage = Self.imageUtil_ImagesRatioUtil_t.create(newWidth, newHeight)
        Local g:Graphics2D = newBufferedImage.createGraphics()
        If point_l.x > 0 Then
            Local firstColumnBufferedImage:BufferedImage = bufferedImage_l.getSubimage(0, 0, 1, bufferedImage_l.getHeight())
            Local lastColumnBufferedImage:BufferedImage = bufferedImage_l.getSubimage(bufferedImage_l.getWidth() - 1, 0, 1, bufferedImage_l.getHeight())
            Self.logUtil_t.putF("Draw some columns to fill in gap", Self, "fudge")
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < point_l.x
                g.drawImage(firstColumnBufferedImage, index, 0, Null)
                g.drawImage(lastColumnBufferedImage, newWidth - index, 0, Null)
                    index :+ 1
                Wend
            End If
        End If
        If point_l.y > 0 Then
            Local firstRowBufferedImage:BufferedImage = bufferedImage_l.getSubimage(0, 0, bufferedImage_l.getWidth(), 1)
            Local lastRowBufferedImage:BufferedImage = bufferedImage_l.getSubimage(0, bufferedImage_l.getHeight() - 1, bufferedImage_l.getWidth(), 1)
            Self.logUtil_t.putF("Draw some rows to fill in gap", Self, "fudge")
            If 1 Then
                Local index:Int = 0
                #jl4
                While index < point_l.y
                g.drawImage(firstRowBufferedImage, 0, index, Null)
                g.drawImage(lastRowBufferedImage, 0, newHeight - index, Null)
                    index :+ 1
                Wend
            End If
        End If
        g.drawImage(bufferedImage_l, point_l.x, point_l.y, bufferedImage_l.getWidth(), bufferedImage_l.getHeight(), Null)
        Return newBufferedImage
    End Method
    

    Method fudge:BufferedImage[](bufferedImageArray:BufferedImage[], totalImages:Int, ratio:Double)
        Local end_:Int = totalImages
        If bufferedImageArray.Length < totalImages Then
            end_ = bufferedImageArray.Length
        End If
        Local fudgedBufferedImageArray:BufferedImage[] = New BufferedImage[end_]
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < end_
            fudgedBufferedImageArray[index] = Self.fudge(bufferedImageArray[index], ratio)
                index :+ 1
            Wend
        End If
        Return fudgedBufferedImageArray
    End Method
End Type

Type ImagesRatioUtil_S
    Global jinst:ImagesRatioUtil_S
    Field instance:ImagesRatioUtil

    Function jc:ImagesRatioUtil_S()
        If jinst = Null Then
            jinst = New ImagesRatioUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImagesRatioUtil.jinit_ImagesRatioUtil()
    End Method
    

    Function getInstance:ImagesRatioUtil()
        Return ImagesRatioUtil_S.jc().instance
    End Function
End Type

