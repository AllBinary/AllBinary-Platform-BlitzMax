' Generated Code Do Not Modify
' package javax.microedition.lcdui
' juses NullImage Image RuntimeException Graphics NullUtil

Type PlatformImage Extends JObject

    Method jinit_PlatformImage:PlatformImage()
        Return Self
    End Method
    

    Method getImage:Object(graphicsSurface2:Object)
        Return NullImage_S.jc().NULL_IMAGE
    End Method
    

    Method getSurfaceWidth:Int(graphicsSurface2:Object, width:Int)
        Return width
    End Method
    

    Method getSurfaceHeight:Int(graphicsSurface2:Object, height:Int)
        Return height
    End Method
    

    Method getWidth:Int(image_l:Image, width:Int)
        Return width
    End Method
    

    Method getHeight:Int(image_l:Image, height:Int)
        Return height
    End Method
    

    Method getGraphics:Graphics(graphicsSurface:Object, width:Int, height:Int, image_l:Image)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method drawImage(image_l:Image, x:Int, y:Int, anchor:Int, g2:Graphics, g:Object)
    End Method
    

    Method drawRegion(image_l:Image, x_src:Int, y_src:Int, width:Int, height:Int, transform:Int, x_dst:Int, y_dst:Int, anchor:Int, g:Graphics)
    End Method
    

    Method getRGB(argb:Int[], offset:Int, scanlength:Int, x:Int, y:Int, width:Int, height:Int, image_l:Image)
    End Method
    

    Method setRGB(argb:Int[], offset:Int, scanlength:Int, x:Int, y:Int, width:Int, height:Int, image_l:Image)
    End Method
    

    Method getData:Int[](image_l:Image)
        Return NullUtil_S.getInstance().NULL_INT_ARRAY
    End Method
End Type

Type PlatformImage_S
    Global jinst:PlatformImage_S

    Function jc:PlatformImage_S()
        If jinst = Null Then
            jinst = New PlatformImage_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

