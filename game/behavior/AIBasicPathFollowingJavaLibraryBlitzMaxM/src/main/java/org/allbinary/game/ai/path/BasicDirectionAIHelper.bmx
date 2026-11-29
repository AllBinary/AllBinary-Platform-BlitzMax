' Generated Code Do Not Modify
' package org.allbinary.game.ai.path
' juses AngleInfo JMath Canvas JInteger AngleIncrementInfo DirectionFactory Direction

Type BasicDirectionAIHelper Extends JObject
    Field name_BasicDirectionAIHelper:String
    Field angleInfo_BasicDirectionAIHelper_t:AngleInfo
    

    Method jinit_BasicDirectionAIHelper:BasicDirectionAIHelper(name:String, angleInfo_l:AngleInfo)
        Self.name_BasicDirectionAIHelper = name
        Self.angleInfo_BasicDirectionAIHelper_t = angleInfo_l
        Return Self
    End Method
    

    Method turnAI:Int(frame:Int)
        Local keyDirection:Int = -1
        Local directionAngle:Int = Self.angleInfo_BasicDirectionAIHelper_t.getAngleIncrementInfo().getFrameAngle(frame)
        Local angle:Int = Self.angleInfo_BasicDirectionAIHelper_t.getAngle()
        Local degrees:Int = JMath_S.abs(directionAngle - angle)
        If degrees < 180 Then
            If angle > directionAngle Then
                keyDirection = Canvas_S.jc().LEFT
            ElseIf angle < directionAngle Then
                keyDirection = Canvas_S.jc().RIGHT
            End If
        Else
            If angle > directionAngle Then
                keyDirection = Canvas_S.jc().RIGHT
            ElseIf angle < directionAngle Then
                keyDirection = Canvas_S.jc().LEFT
            End If
        End If
        Return keyDirection
    End Method
    

    Method getAIKeyPressed:Int(frame:JInteger)
        Local angle:Int = JR.toShort(Int(Self.angleInfo_BasicDirectionAIHelper_t.getAngleIncrementInfo().getFrameAngle(frame.intValue())))
        If Self.angleInfo_BasicDirectionAIHelper_t.getAngle() <> angle Then
            Return Self.turnAI(frame.intValue())
        Else
            Return Canvas_S.jc().UP
        End If
        Return 0
    End Method
    

    Method getAIKeyPressedFromDirection:Int(geographicMapDirectionData:Direction)
        Local keyDirection:Int = -1
        Local angleIncrementInfo_l:AngleIncrementInfo = Self.angleInfo_BasicDirectionAIHelper_t.getAngleIncrementInfo()
        Local directionFactory_l:DirectionFactory = DirectionFactory_S.getInstance()
        If geographicMapDirectionData = directionFactory_l.DOWN Then
            keyDirection = Self.getAIKeyPressed(angleIncrementInfo_l.DOWN_FRAME)
        ElseIf geographicMapDirectionData = directionFactory_l.UP Then
            keyDirection = Self.getAIKeyPressed(angleIncrementInfo_l.UP_FRAME)
        ElseIf geographicMapDirectionData = directionFactory_l.LEFT Then
            keyDirection = Self.getAIKeyPressed(angleIncrementInfo_l.LEFT_FRAME)
        ElseIf geographicMapDirectionData = directionFactory_l.RIGHT Then
            keyDirection = Self.getAIKeyPressed(angleIncrementInfo_l.RIGHT_FRAME)
        End If
        Return keyDirection
    End Method
    

    Method getAngleInfoP:AngleInfo()
        Return Self.angleInfo_BasicDirectionAIHelper_t
    End Method
    

    Method getName:String()
        Return Self.name_BasicDirectionAIHelper
    End Method
End Type

Type BasicDirectionAIHelper_S
    Global jinst:BasicDirectionAIHelper_S

    Function jc:BasicDirectionAIHelper_S()
        If jinst = Null Then
            jinst = New BasicDirectionAIHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

