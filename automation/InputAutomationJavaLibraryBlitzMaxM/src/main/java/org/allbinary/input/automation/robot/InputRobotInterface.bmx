' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot
' juses HelpSet BufferedImage Rectangle JInteger Color Point Exception

Interface InputRobotInterface
    Method getName:String()
    Method getHelpSet:HelpSet()
    Method createScreenCapture:BufferedImage(screenRect:Rectangle)
    Method delay(ms:JInteger)
    Method getAutoDelay:JInteger()
    Method getPixelColor:Color(x:JInteger, y:JInteger)
    Method isAutoWaitForIdle:Int()
    Method keyPress(keycode:JInteger)
    Method keyRelease(keycode:JInteger)
    Method getMousePoint:Point()
    Method mouseMove(x:JInteger, y:JInteger)
    Method mousePress(buttons:JInteger)
    Method mouseRelease(buttons:JInteger)
    Method mouseWheel(wheelAmt:JInteger)
    Method setAutoDelay(ms:JInteger)
    Method setAutoWaitForIdle(isOn:Int)
    Method waitForIdle()
    Method mouseMove(point_l:Point)
    Method mouseMoveToTarget(rectangle_l:Rectangle)
    Method mouseMoveToTarget(rectangle_l:Rectangle, x:JInteger, y:JInteger)
End Interface

Type InputRobotInterface_S
    Global jinst:InputRobotInterface_S

    Function jc:InputRobotInterface_S()
        If jinst = Null Then
            jinst = New InputRobotInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

