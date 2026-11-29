' Generated Code Do Not Modify
' package org.allbinary.logic.visual.media
' juses ImageIO AbFileNativeUtil BufferedImage AbFile Exception RenderedImage

Type ImageIOUtil Extends JObject

    Method jinit_ImageIOUtil:ImageIOUtil()
        Return Self
    End Method
End Type

Type ImageIOUtil_S
    Global jinst:ImageIOUtil_S

    Function jc:ImageIOUtil_S()
        If jinst = Null Then
            jinst = New ImageIOUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function read:BufferedImage(file:AbFile)
        Return ImageIO_S.read(AbFileNativeUtil_S.get(file))
    End Function
    

    Function write:Int(renderedImage_l:RenderedImage, name:String, file:AbFile)
        Return ImageIO_S.write(renderedImage_l, name, AbFileNativeUtil_S.get(file))
    End Function
End Type

