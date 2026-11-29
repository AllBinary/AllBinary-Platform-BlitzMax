' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil ImageUtil GraphicsEnvironment GraphicsDevice GraphicsConfiguration BufferedImage CommonLabels Graphics2D ImageUnifierProperties

Type ImageUnifierUtil Extends JObject
    Field logUtil_t:LogUtil
    Field imageUtil_ImageUnifierUtil_t:ImageUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageUnifierUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.imageUtil_ImageUnifierUtil_t = ImageUtil_S.getInstance()
    End Method
    

    Method jinit_ImageUnifierUtil:ImageUnifierUtil()
        Self.jfields_ImageUnifierUtil()
        Return Self
    End Method
    

    Method getDefaultConfiguration:GraphicsConfiguration()
        Local ge:GraphicsEnvironment = GraphicsEnvironment_S.getLocalGraphicsEnvironment()
        Local gd:GraphicsDevice = ge.getDefaultScreenDevice()
        Return gd.getDefaultConfiguration()
    End Method
    

    Method getImage:BufferedImage(bufferedImageArray:BufferedImage[], imageUnifierProperties_l:ImageUnifierProperties)
        Local newBufferedImage:BufferedImage = Self.imageUtil_ImageUnifierUtil_t.create(imageUnifierProperties_l.getWidth(), imageUnifierProperties_l.getHeight())
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        Self.logUtil_t.putF(((("Setting Image - " + commonLabels_l.WIDTH_LABEL) + JR.str(newBufferedImage.getWidth())) + commonLabels_l.HEIGHT_LABEL) + JR.str(newBufferedImage.getHeight()), Self, "getImage")
        Local g:Graphics2D = newBufferedImage.createGraphics()
        Local columnIndex:Int = 0
        Local rowIndex:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < bufferedImageArray.Length
            Local x:Int = imageUnifierProperties_l.getImageUnifierCell().getWidth().intValue() * JR.postAddI(columnIndex, 1)
            Local y:Int = imageUnifierProperties_l.getImageUnifierCell().getHeight().intValue() * rowIndex
            Self.logUtil_t.putF((((("Adding Image: " + String(index)) + " x: ") + String(x)) + " y: ") + String(y), Self, "getImage")
            g.drawImage(bufferedImageArray[index], x, y, imageUnifierProperties_l.getImageUnifierCell().getWidth().intValue(), imageUnifierProperties_l.getImageUnifierCell().getHeight().intValue(), Null)
            Local totalColumnsMinusOne:Int = (imageUnifierProperties_l.getColumns().intValue() - 1)
            If columnIndex > totalColumnsMinusOne Then
                rowIndex :+ 1
                columnIndex = 0
            End If
                index :+ 1
            Wend
        End If
        g.dispose()
        Return newBufferedImage
    End Method
End Type

Type ImageUnifierUtil_S
    Global jinst:ImageUnifierUtil_S
    Field instance:ImageUnifierUtil

    Function jc:ImageUnifierUtil_S()
        If jinst = Null Then
            jinst = New ImageUnifierUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageUnifierUtil.jinit_ImageUnifierUtil()
    End Method
    

    Function getInstance:ImageUnifierUtil()
        Return ImageUnifierUtil_S.jc().instance
    End Function
End Type

