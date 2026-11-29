' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Image OpenGLUtil OpenGLESImageExclusionUtil OpenGLESImage

Type SwtOpenGLESImageBridge Extends JObject
    

    Method jinit_SwtOpenGLESImageBridge:SwtOpenGLESImageBridge()
        Return Self
    End Method
End Type

Type SwtOpenGLESImageBridge_S
    Global jinst:SwtOpenGLESImageBridge_S

    Function jc:SwtOpenGLESImageBridge_S()
        If jinst = Null Then
            jinst = New SwtOpenGLESImageBridge_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function addImage:Image(util:OpenGLUtil, image_l:Image)
        Return util.addImage(image_l)
    End Function
    

    Function isCustomScaling:Int(util:OpenGLESImageExclusionUtil, image_l:Image)
        Return util.isCustomScaling(image_l)
    End Function
    

    Function getOpenGLESImage:OpenGLESImage(image_l:Image)
        Return OpenGLESImage(image_l)
    End Function
    

    Function getBitmapImage:Image(image_l:OpenGLESImage)
        Return image_l.openGLBitmap.getImage()
    End Function
    

    Function asImage:Image(image_l:OpenGLESImage)
        Return image_l
    End Function
End Type

