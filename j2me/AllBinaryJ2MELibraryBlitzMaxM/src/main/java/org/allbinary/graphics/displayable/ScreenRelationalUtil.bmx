' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable
' juses Image DisplayInfoSingleton

Type ScreenRelationalUtil Extends JObject

    Method jinit_ScreenRelationalUtil:ScreenRelationalUtil()
        Return Self
    End Method
    

    Method getScaleImage:Float(image_l:Image)
        Local jhaN71487:Int = image_l.getWidth(); Return Self.getScaleWH(jhaN71487, image_l.getHeight())
    End Method
    

    Method getScaleWH:Float(aWidth:Int, aHeight:Int)
        Return Self.getScaleWHA(aWidth, aHeight, 20)
    End Method
    

    Method getScaleWHA:Float(aWidth:Int, aHeight:Int, add:Int)
        Local displayInfoSingleton_l:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Local last:Int[] = displayInfoSingleton_l.getLast()
        Local width:Float = Float(last[displayInfoSingleton_l.WIDTH])
        Local height:Float = Float(last[displayInfoSingleton_l.HEIGHT])
        Local largestSize:Float = width
        If largestSize < height Then
            largestSize = height
        End If
        Local scale:Float = (largestSize) / Float(aWidth)
        Return scale
    End Method
    

    Method getScaledHeight:Int(aWidth:Int, aHeight:Int)
        Return JR.d2i((Self.getScaleWH(aWidth, aHeight) * Float(aHeight)))
    End Method
    

    Method getScaledHeightAdd:Int(aWidth:Int, aHeight:Int, add:Int)
        Return JR.d2i((Self.getScaleWHA(aWidth, aHeight, add) * Float(aHeight)))
    End Method
End Type

Type ScreenRelationalUtil_S
    Global jinst:ScreenRelationalUtil_S
    Field instance:ScreenRelationalUtil

    Function jc:ScreenRelationalUtil_S()
        If jinst = Null Then
            jinst = New ScreenRelationalUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ScreenRelationalUtil.jinit_ScreenRelationalUtil()
    End Method
    

    Function getInstance:ScreenRelationalUtil()
        Return ScreenRelationalUtil_S.jc().instance
    End Function
End Type

