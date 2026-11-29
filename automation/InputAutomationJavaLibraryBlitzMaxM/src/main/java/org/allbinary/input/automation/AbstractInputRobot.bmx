' Generated Code Do Not Modify
' package org.allbinary.input.automation
' juses LogUtil HelpSet Point PointHelper Rectangle JInteger Exception RuntimeException

Type AbstractInputRobot Extends JObject
    Field logUtil_t:LogUtil
    Field helpSet_AbstractInputRobot_t:HelpSet

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbstractInputRobot()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AbstractInputRobot:AbstractInputRobot(helpSet_l:HelpSet)
        Self.jfields_AbstractInputRobot()
        Self.setHelpSet(helpSet_l)
        Return Self
    End Method
    

    Method getHelpSet:HelpSet()
        Return Self.helpSet_AbstractInputRobot_t
    End Method
    

    Method mouseMove(point_l:Point)
        Self.mouseMove(point_l.x, point_l.y)
        Self.logUtil_t.putF((("Moved Mouse To: x: " + String(point_l.x)) + " y: ") + String(point_l.y), Self, "moveMouse")
    End Method
    

    Method mouseMoveToTarget(rectangle_l:Rectangle, x:JInteger, y:JInteger)
        Local point_l:Point = PointHelper_S.getCenterPoint(rectangle_l)
        Self.mouseMove(point_l.x + x, point_l.y + y)
        Self.logUtil_t.putF((((("Moved Mouse To: x: " + String(point_l.x)) + " y: ") + String(point_l.y)) + " in the middle of: ") + JR.str(rectangle_l), Self, "moveMouseToTarget")
    End Method
    

    Method mouseMoveToTarget(rectangle_l:Rectangle)
        Self.mouseMoveToTarget(rectangle_l, 0, 0)
    End Method
    

    Method mouseMove(x:JInteger, y:JInteger)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setHelpSet(helpSet_l:HelpSet)
        Self.helpSet_AbstractInputRobot_t = helpSet_l
    End Method
End Type

Type AbstractInputRobot_S
    Global jinst:AbstractInputRobot_S

    Function jc:AbstractInputRobot_S()
        If jinst = Null Then
            jinst = New AbstractInputRobot_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

