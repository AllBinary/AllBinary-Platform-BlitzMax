' Generated Code Do Not Modify
' package org.allbinary.input.media.image.capture
' juses LogUtil CommonStrings Exception Toolkit Dimension Rectangle InputRobotFactory ABHashtable BufferedImage InputRobotInterface

Type ScreenScavangerRobot Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScreenScavangerRobot()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ScreenScavangerRobot:ScreenScavangerRobot()
        Self.jfields_ScreenScavangerRobot()
        Return Self
    End Method
    

    Method getScreenAsBufferedImages:BufferedImage[]()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getScreenAsBufferedImages")
        Local dimScreenSize:Dimension = Toolkit_S.getDefaultToolkit().getScreenSize()
        Local rectScreenSize:Rectangle = New Rectangle.jinit_Rectangle(dimScreenSize)
        Local robotHashtable:ABHashtable = InputRobotFactory_S.getInstance().get()
        Local bufferedImageArray:BufferedImage[] = New BufferedImage[1]
        Local index:Int = 0
        Local inputRobotInterface_l:InputRobotInterface = InputRobotInterface(robotHashtable.get("Java Robot"))
        bufferedImageArray[index] = inputRobotInterface_l.createScreenCapture(rectScreenSize)
        Self.logUtil_t.putF("Finish", Self, "getScreenAsBufferedImages")
        Return bufferedImageArray
    End Method
End Type

Type ScreenScavangerRobot_S
    Global jinst:ScreenScavangerRobot_S

    Function jc:ScreenScavangerRobot_S()
        If jinst = Null Then
            jinst = New ScreenScavangerRobot_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

