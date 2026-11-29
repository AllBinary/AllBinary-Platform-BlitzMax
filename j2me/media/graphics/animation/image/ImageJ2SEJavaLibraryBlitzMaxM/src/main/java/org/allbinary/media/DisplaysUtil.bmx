' Generated Code Do Not Modify
' package org.allbinary.media
' juses Toolkit Dimension Rectangle PointFactory GraphicsEnvironment GraphicsDevice DisplayMode

Type DisplaysUtil Extends JObject

    Method jinit_DisplaysUtil:DisplaysUtil()
        Return Self
    End Method
    

    Method getPrimaryScreenSize:Rectangle()
        Local dimension_l:Dimension = Toolkit_S.getDefaultToolkit().getScreenSize()
        Return New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, dimension_l.width, dimension_l.height)
    End Method
    

    Method getScreenSizesAsRectangleArray:Rectangle[]()
        Local graphicsEnvironment_l:GraphicsEnvironment = GraphicsEnvironment_S.getLocalGraphicsEnvironment()
        Local graphicsDeviceArray:GraphicsDevice[] = graphicsEnvironment_l.getScreenDevices()
        Local graphicsDevice_l:GraphicsDevice
        Local displayMode_l:DisplayMode
        Local rectangle_l:Rectangle
        Local size:Int = graphicsDeviceArray.Length
        Local rectangleArray:Rectangle[] = New Rectangle[size]
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            graphicsDevice_l = graphicsDeviceArray[index]
            displayMode_l = graphicsDevice_l.getDisplayMode()
            rectangle_l = New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, displayMode_l.getWidth(), displayMode_l.getHeight())
            rectangleArray[index] = rectangle_l
                index :+ 1
            Wend
        End If
        Return rectangleArray
    End Method
End Type

Type DisplaysUtil_S
    Global jinst:DisplaysUtil_S
    Field instance:DisplaysUtil

    Function jc:DisplaysUtil_S()
        If jinst = Null Then
            jinst = New DisplaysUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DisplaysUtil.jinit_DisplaysUtil()
    End Method
    

    Function getInstance:DisplaysUtil()
        Return DisplaysUtil_S.jc().instance
    End Function
End Type

