' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil StringUtil ImageUtil BufferedImage ImageProcessorInput ImageProcessedVisitor Exception

Type CanvasExpandUtil Extends JObject
    Field logUtil_t:LogUtil
    Field stringUtil_CanvasExpandUtil_t:StringUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CanvasExpandUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.stringUtil_CanvasExpandUtil_t = StringUtil_S.getInstance()
    End Method

    Method jinit_CanvasExpandUtil:CanvasExpandUtil()
        Self.jfields_CanvasExpandUtil()
        Return Self
    End Method
    

    Method process(imageProcessorInput_l:ImageProcessorInput, increaseX:Int, increaseY:Int, visitor:ImageProcessedVisitor)
        Local imageUtil_l:ImageUtil = ImageUtil_S.getInstance()
        Local bufferedImageArray:BufferedImage[] = imageProcessorInput_l.getBufferedImageArray()
        Local subBufferedImageArray:BufferedImage[] = New BufferedImage[bufferedImageArray.Length]
        Local size:Int = bufferedImageArray.Length
        Local bufferedImage_l:BufferedImage
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            bufferedImage_l = bufferedImageArray[index]
            subBufferedImageArray[index] = imageUtil_l.createBufferedImage(bufferedImage_l, bufferedImage_l.getWidth() + increaseX, bufferedImage_l.getHeight() + increaseY, False)
            visitor.visit(subBufferedImageArray[index], Self.stringUtil_CanvasExpandUtil_t.EMPTY_STRING, index)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type CanvasExpandUtil_S
    Global jinst:CanvasExpandUtil_S
    Field instance:CanvasExpandUtil

    Function jc:CanvasExpandUtil_S()
        If jinst = Null Then
            jinst = New CanvasExpandUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CanvasExpandUtil.jinit_CanvasExpandUtil()
    End Method
    

    Function getInstance:CanvasExpandUtil()
        Return CanvasExpandUtil_S.jc().instance
    End Function
End Type

