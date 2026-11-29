' Generated Code Do Not Modify
' package org.allbinary.input.automation.robot
' juses InputRobotInterface LogUtil Robot GraphicsDevice Exception HelpSet MouseInfo Point PointHelper StringMaker StringUtil Rectangle JInteger BufferedImage Color

Type InputRobot Extends JObject Implements InputRobotInterface
    Field logUtil_t:LogUtil
    Field robot_InputRobot_t:Robot

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputRobot()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InputRobot:InputRobot(graphicsDevice_l:GraphicsDevice)
        Self.jfields_InputRobot()
        Self.robot_InputRobot_t = New Robot.jinit_Robot(graphicsDevice_l)
        Return Self
    End Method
    

    Method getName:String()
        Return InputRobot_S.jc().NAME
    End Method
    

    Method getHelpSet:HelpSet()
        Return Null
    End Method
    

    Method getMousePoint:Point()
        Local point_l:Point = MouseInfo_S.getPointerInfo().getLocation()
        Return point_l
    End Method
    

    Method mouseMoveToTarget(rectangle_l:Rectangle, x:JInteger, y:JInteger)
        Local point_l:Point = PointHelper_S.getCenterPoint(rectangle_l)
        Self.robot_InputRobot_t.mouseMove(point_l.x + x, point_l.y + y)
        Local message:String = New StringMaker.jinit_StringMaker().append("Moved Mouse To: x: ").appendint(point_l.x).append(" y: ").appendint(point_l.y).append(" in the middle of: ").append(StringUtil_S.getInstance().toString(rectangle_l)).toString()
        Self.logUtil_t.putF(message, Self, "moveMouseToTarget")
    End Method
    

    Method mouseMove(point_l:Point)
        Self.mouseMove(point_l.x, point_l.y)
    End Method
    

    Method mouseMove(x:Int, y:Int)
        Self.robot_InputRobot_t.mouseMove(x, y)
        Local message:String = New StringMaker.jinit_StringMaker().append("Moved Mouse To: x: ").appendint(x).append(" y: ").appendint(y).toString()
        Self.logUtil_t.putF(message, Self, "moveMouse")
    End Method
    

    Method mouseMoveToTarget(rectangle_l:Rectangle)
        Self.mouseMoveToTarget(rectangle_l, 0, 0)
    End Method
    

    Method createScreenCapture:BufferedImage(screenRect:Rectangle)
        Return Self.robot_InputRobot_t.createScreenCapture(screenRect)
    End Method
    

    Method delay(ms:JInteger)
        Self.robot_InputRobot_t.delay(ms)
    End Method
    

    Method getAutoDelay:JInteger()
        Return Self.robot_InputRobot_t.getAutoDelay()
    End Method
    

    Method getPixelColor:Color(x:JInteger, y:JInteger)
        Return Self.robot_InputRobot_t.getPixelColor(x, y)
    End Method
    

    Method isAutoWaitForIdle:Int()
        Return Self.robot_InputRobot_t.isAutoWaitForIdle()
    End Method
    

    Method keyPress(keycode:JInteger)
        Self.robot_InputRobot_t.keyPress(keycode)
    End Method
    

    Method keyRelease(keycode:JInteger)
        Self.robot_InputRobot_t.keyRelease(keycode)
    End Method
    

    Method mouseMove(x:JInteger, y:JInteger)
        Self.robot_InputRobot_t.mouseMove(x, y)
    End Method
    

    Method mousePress(buttons:JInteger)
        Self.robot_InputRobot_t.mousePress(buttons)
    End Method
    

    Method mouseRelease(buttons:JInteger)
        Self.robot_InputRobot_t.mouseRelease(buttons)
    End Method
    

    Method mouseWheel(wheelAmt:JInteger)
        Self.robot_InputRobot_t.mouseWheel(wheelAmt)
    End Method
    

    Method setAutoDelay(ms:JInteger)
        Self.robot_InputRobot_t.setAutoDelay(ms)
    End Method
    

    Method setAutoWaitForIdle(isOn:Int)
        Self.robot_InputRobot_t.setAutoWaitForIdle(isOn)
    End Method
    

    Method toString:String()
        Return Self.robot_InputRobot_t.toString()
    End Method
    

    Method waitForIdle()
        Self.robot_InputRobot_t.waitForIdle()
    End Method
    

    Method on()
    End Method
    

    Method off()
    End Method
End Type

Type InputRobot_S
    Global jinst:InputRobot_S
    Field NAME:String

    Function jc:InputRobot_S()
        If jinst = Null Then
            jinst = New InputRobot_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Java Robot"
    End Method
End Type

