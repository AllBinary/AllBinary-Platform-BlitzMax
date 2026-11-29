' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil StringUtil BufferedImage ImageProcessorInput ImageProcessedVisitor IOException

Type CanvasTrimUtil Extends JObject
    Field logUtil_t:LogUtil
    Field stringUtil_CanvasTrimUtil_t:StringUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CanvasTrimUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.stringUtil_CanvasTrimUtil_t = StringUtil_S.getInstance()
    End Method

    Method jinit_CanvasTrimUtil:CanvasTrimUtil()
        Self.jfields_CanvasTrimUtil()
        Return Self
    End Method
    

    Method process(imageProcessorInput_l:ImageProcessorInput, cutCanvasFromLeftReduction:Int, cutCanvasFromTopReduction:Int, cutCanvasFromRightReduction:Int, cutCanvasFromBottomReduction:Int, visitor:ImageProcessedVisitor)
        Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
        Local subBufferedImageArray:BufferedImage[] = New BufferedImage[bufferedImageArray.Length]
        Local size:Int = bufferedImageArray.Length
        Local bufferedImage_l:BufferedImage
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            bufferedImage_l = bufferedImageArray[index]
            subBufferedImageArray[index] = bufferedImage_l.getSubimage(cutCanvasFromLeftReduction, cutCanvasFromTopReduction, (bufferedImage_l.getWidth() - cutCanvasFromLeftReduction) - cutCanvasFromRightReduction, (bufferedImage_l.getHeight() - cutCanvasFromTopReduction) - cutCanvasFromBottomReduction)
            visitor.visit(subBufferedImageArray[index], Self.stringUtil_CanvasTrimUtil_t.EMPTY_STRING, index)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type CanvasTrimUtil_S
    Global jinst:CanvasTrimUtil_S
    Field instance:CanvasTrimUtil

    Function jc:CanvasTrimUtil_S()
        If jinst = Null Then
            jinst = New CanvasTrimUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CanvasTrimUtil.jinit_CanvasTrimUtil()
    End Method
    

    Function getInstance:CanvasTrimUtil()
        Return CanvasTrimUtil_S.jc().instance
    End Function
End Type

