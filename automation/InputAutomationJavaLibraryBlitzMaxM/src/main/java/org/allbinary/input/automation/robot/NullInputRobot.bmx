' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot
' juses AbstractInputRobot InputRobotInterface LogUtil Exception HelpSet PointFactory Point JInteger BufferedImage Rectangle Color

Type NullInputRobot Extends AbstractInputRobot Implements InputRobotInterface
    ' logUtil is the field of AbstractInputRobot

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullInputRobot()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NullInputRobot:NullInputRobot()
        Self.jinit_AbstractInputRobot(Null)
        Self.jfields_NullInputRobot()
        Return Self
    End Method
    

    Method getName:String()
        Return NullInputRobot_S.jc().NAME
    End Method
    

    Method getHelpSet:HelpSet()
        Return Null
    End Method
    

    Method getMousePoint:Point()
        Return PointFactory_S.getInstance(0, 0)
    End Method
    

    Method keyPress(keycode:JInteger)
        Self.logUtil_t.putF("KeyCode: " + JR.str(keycode), Self, "keyPress")
    End Method
    

    Method keyRelease(keycode:JInteger)
        Self.logUtil_t.putF("KeyCode: " + JR.str(keycode), Self, "keyRelease")
    End Method
    

    Method mouseMove(x:JInteger, y:JInteger)
        Self.logUtil_t.putF((("X: " + JR.str(x)) + " Y: ") + JR.str(y), Self, "mouseMove")
    End Method
    

    Method mousePress(buttons:JInteger)
        Self.logUtil_t.putF("Buttons: " + JR.str(buttons), Self, "mousePress")
    End Method
    

    Method mouseRelease(buttons:JInteger)
        Self.logUtil_t.putF("Buttons: " + JR.str(buttons), Self, "mouseRelease")
    End Method
    

    Method createScreenCapture:BufferedImage(screenRect:Rectangle)
        Return Null
    End Method
    

    Method delay(ms:JInteger)
    End Method
    

    Method getAutoDelay:JInteger()
        Return -1
    End Method
    

    Method getPixelColor:Color(x:JInteger, y:JInteger)
        Return Null
    End Method
    

    Method isAutoWaitForIdle:Int()
        Return False
    End Method
    

    Method mouseWheel(wheelAmt:JInteger)
    End Method
    

    Method setAutoDelay(ms:JInteger)
    End Method
    

    Method setAutoWaitForIdle(isOn:Int)
    End Method
    

    Method toString:String()
        Return "DirectXWindowsInputRobot"
    End Method
    

    Method waitForIdle()
    End Method
    

    Method mouseMove(point_l:Point)
        Super.mouseMove(point_l)
    End Method
    

    Method mouseMoveToTarget(rectangle_l:Rectangle)
        Super.mouseMoveToTarget(rectangle_l)
    End Method
    

    Method mouseMoveToTarget(rectangle_l:Rectangle, x:JInteger, y:JInteger)
        Super.mouseMoveToTarget(rectangle_l, x, y)
    End Method
End Type

Type NullInputRobot_S
    Global jinst:NullInputRobot_S
    Field LIBRARY_NAME:String
    Field NAME:String

    Function jc:NullInputRobot_S()
        If jinst = Null Then
            jinst = New NullInputRobot_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.LIBRARY_NAME = "null"
        Self.NAME = "NULL"
    End Method
End Type

