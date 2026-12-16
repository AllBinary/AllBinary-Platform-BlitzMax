' Generated Code Do Not Modify
' package org.allbinary.input.motion
' juses LogUtil CommonStrings PreLogUtil MotionGestureConfigurationFactory MotionGestureConfiguration TouchMotionGestureFactory BasicArrayListD BasicArrayList DiagonalDownLeftTouchInputToGameKeyEventAction DiagonalDownRightTouchInputToGameKeyEventAction DiagonalUpLeftTouchInputToGameKeyEventAction DiagonalUpRightTouchInputToGameKeyEventAction LeftTouchInputToGameKeyEventAction RightTouchInputToGameKeyEventAction DownTouchInputToGameKeyEventAction UpTouchInputToGameKeyEventAction ReleaseTouchInputToGameKeyEventAction Exception

Type CompleteMotionGestureInputToGameMotionGestureInput Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CompleteMotionGestureInputToGameMotionGestureInput()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_CompleteMotionGestureInputToGameMotionGestureInput:CompleteMotionGestureInputToGameMotionGestureInput()
        Self.jfields_CompleteMotionGestureInputToGameMotionGestureInput()
        Return Self
    End Method
    

    Method init()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            PreLogUtil_S.put("Compound Motion Gestures", Self, commonStrings_l.INIT)
            Local motionGestureConfiguration_l:MotionGestureConfiguration = MotionGestureConfigurationFactory_S.getInstance()
            Local touchMotionGestureFactory_l:TouchMotionGestureFactory = TouchMotionGestureFactory_S.getInstance()
            Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            list.add(touchMotionGestureFactory_l.DIAGONAL_DOWN_LEFT)
            motionGestureConfiguration_l.addMotionGestureAction(list, DiagonalDownLeftTouchInputToGameKeyEventAction_S.getInstance())
            list = New BasicArrayListD.jinit_BasicArrayListD()
            list.add(touchMotionGestureFactory_l.DIAGONAL_DOWN_RIGHT)
            motionGestureConfiguration_l.addMotionGestureAction(list, DiagonalDownRightTouchInputToGameKeyEventAction_S.getInstance())
            list = New BasicArrayListD.jinit_BasicArrayListD()
            list.add(touchMotionGestureFactory_l.DIAGONAL_UP_LEFT)
            motionGestureConfiguration_l.addMotionGestureAction(list, DiagonalUpLeftTouchInputToGameKeyEventAction_S.getInstance())
            list = New BasicArrayListD.jinit_BasicArrayListD()
            list.add(touchMotionGestureFactory_l.DIAGONAL_UP_RIGHT)
            motionGestureConfiguration_l.addMotionGestureAction(list, DiagonalUpRightTouchInputToGameKeyEventAction_S.getInstance())
            list = New BasicArrayListD.jinit_BasicArrayListD()
            list.add(touchMotionGestureFactory_l.LEFT)
            motionGestureConfiguration_l.addMotionGestureAction(list, LeftTouchInputToGameKeyEventAction_S.getInstance())
            list = New BasicArrayListD.jinit_BasicArrayListD()
            list.add(touchMotionGestureFactory_l.RIGHT)
            motionGestureConfiguration_l.addMotionGestureAction(list, RightTouchInputToGameKeyEventAction_S.getInstance())
            list = New BasicArrayListD.jinit_BasicArrayListD()
            list.add(touchMotionGestureFactory_l.DOWN)
            motionGestureConfiguration_l.addMotionGestureAction(list, DownTouchInputToGameKeyEventAction_S.getInstance())
            list = New BasicArrayListD.jinit_BasicArrayListD()
            list.add(touchMotionGestureFactory_l.UP)
            motionGestureConfiguration_l.addMotionGestureAction(list, UpTouchInputToGameKeyEventAction_S.getInstance())
            list = New BasicArrayListD.jinit_BasicArrayListD()
            list.add(touchMotionGestureFactory_l.RELEASED)
            motionGestureConfiguration_l.addMotionGestureAction(list, ReleaseTouchInputToGameKeyEventAction_S.getInstance())
        Catch e:Exception
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.INIT, e)
        End Try
    End Method
End Type

Type CompleteMotionGestureInputToGameMotionGestureInput_S
    Global jinst:CompleteMotionGestureInputToGameMotionGestureInput_S
    Field instance:CompleteMotionGestureInputToGameMotionGestureInput

    Function jc:CompleteMotionGestureInputToGameMotionGestureInput_S()
        If jinst = Null Then
            jinst = New CompleteMotionGestureInputToGameMotionGestureInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CompleteMotionGestureInputToGameMotionGestureInput.jinit_CompleteMotionGestureInputToGameMotionGestureInput()
    End Method
    

    Function getInstance:CompleteMotionGestureInputToGameMotionGestureInput()
        Return CompleteMotionGestureInputToGameMotionGestureInput_S.jc().instance
    End Function
End Type

