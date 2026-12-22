' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses LogUtil RectangleCollisionUtil UpGameKeyEventHandler DownGameKeyEventHandler BasicTouchInputFactory TouchButtonInput CurrentlyPressedTouchButtonSingleton ReleaseHelper TouchScreenFactory MultitouchReleaseHelper GameKeyEvent Exception TouchButtonFactory BasicArrayList Rectangle GPoint TouchButton

Type TouchButtonRecognizer Extends JObject
    Field logUtil_t:LogUtil
    Field rectangleCollisionUtil_TouchButtonRecognizer_t:RectangleCollisionUtil
    Field upGameKeyEventHandler_t:UpGameKeyEventHandler
    Field downGameKeyEventHandler_TouchButtonRecognizer_t:DownGameKeyEventHandler
    Field lastPressedTouchButtonInput_TouchButtonRecognizer:TouchButtonInput
    Field currentlyPressedTouchButtonSingleton_t:CurrentlyPressedTouchButtonSingleton
    Field releaseHelper_TouchButtonRecognizer_t:ReleaseHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchButtonRecognizer()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.rectangleCollisionUtil_TouchButtonRecognizer_t = RectangleCollisionUtil_S.getInstance()
        Self.upGameKeyEventHandler_t = UpGameKeyEventHandler_S.getInstance()
        Self.downGameKeyEventHandler_TouchButtonRecognizer_t = DownGameKeyEventHandler_S.getInstance()
        Self.lastPressedTouchButtonInput_TouchButtonRecognizer = BasicTouchInputFactory_S.getInstance().NONE
        Self.currentlyPressedTouchButtonSingleton_t = CurrentlyPressedTouchButtonSingleton_S.getInstance()
    End Method
    

    Method jinit_TouchButtonRecognizer:TouchButtonRecognizer()
        Self.jfields_TouchButtonRecognizer()
        If TouchScreenFactory_S.getInstance().isMultiTouch() Then
            Self.releaseHelper_TouchButtonRecognizer_t = New MultitouchReleaseHelper.jinit_MultitouchReleaseHelper(Self)
        Else
            Self.releaseHelper_TouchButtonRecognizer_t = New ReleaseHelper.jinit_ReleaseHelper(Self)
        End If
        Return Self
    End Method
    

    Method processRelease(touchButtonInput_l:TouchButtonInput, deviceId:Int)
        Self.releaseHelper_TouchButtonRecognizer_t.release_(touchButtonInput_l, deviceId)
        Local gameKeyEvent_l:GameKeyEvent = touchButtonInput_l.getGameKeyEvent()
        Self.upGameKeyEventHandler_t.fireEvent(gameKeyEvent_l)
        Self.upGameKeyEventHandler_t.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent_l)
        Self.currentlyPressedTouchButtonSingleton_t.remove(touchButtonInput_l)
    End Method
    

    Method releaseTouchButtonInput:Int(x:Int, y:Int, deviceId:Int)
        Local touchButtonInput_l:TouchButtonInput = Self.lastPressedTouchButtonInput_TouchButtonRecognizer
        If Self.currentlyPressedTouchButtonSingleton_t.contains(touchButtonInput_l) Then
            Self.lastPressedTouchButtonInput_TouchButtonRecognizer = BasicTouchInputFactory_S.getInstance().NONE
            Self.processRelease(touchButtonInput_l, deviceId)
            Return True
        Else
            Local list:BasicArrayList = TouchButtonFactory_S.getInstance().getList()
            Local rectangle_l:Rectangle
            Local point:GPoint
            Local touchButton_l:TouchButton
            If 1 Then
                Local index:Int = list.size() - 1
                #jl1
                While index >= 0
                touchButton_l = TouchButton(list.objectArray[index])
                rectangle_l = touchButton_l.getRectangle()
                point = rectangle_l.getPoint()
                Local jhaN71097:Int = point.getX(); Local jhaN71113:Int = point.getY(); Local jhaN71129:Int = rectangle_l.getMaxX(); If Self.rectangleCollisionUtil_TouchButtonRecognizer_t.isInside(jhaN71097, jhaN71113, jhaN71129, rectangle_l.getMaxY(), x, y) Then
                    touchButtonInput_l = touchButton_l.getTouchButtonInput()
                    Self.processRelease(touchButtonInput_l, deviceId)
                    Return True
                End If
                    index :- 1
                Wend
            End If
        End If
        Return False
    End Method
    

    Method pressTouchButtonInput:Int(x:Int, y:Int, deviceId:Int)
        Local list:BasicArrayList = TouchButtonFactory_S.getInstance().getList()
        Local rectangle_l:Rectangle
        Local point:GPoint
        Local touchButton_l:TouchButton
        Local touchButtonInput_l:TouchButtonInput
        Local gameKeyEvent_l:GameKeyEvent
        If 1 Then
            Local index:Int = list.size() - 1
            #jl2
            While index >= 0
            touchButton_l = TouchButton(list.objectArray[index])
            rectangle_l = touchButton_l.getRectangle()
            point = rectangle_l.getPoint()
            Local jhaN71895:Int = point.getX(); Local jhaN71911:Int = point.getY(); Local jhaN71927:Int = rectangle_l.getMaxX(); If Self.rectangleCollisionUtil_TouchButtonRecognizer_t.isInside(jhaN71895, jhaN71911, jhaN71927, rectangle_l.getMaxY(), x, y) Then
                touchButtonInput_l = touchButton_l.getTouchButtonInput()
                If (Not Self.currentlyPressedTouchButtonSingleton_t.contains(touchButtonInput_l)) Then
                    Self.releaseHelper_TouchButtonRecognizer_t.release_(touchButtonInput_l, deviceId)
                    Self.lastPressedTouchButtonInput_TouchButtonRecognizer = touchButtonInput_l
                    Self.currentlyPressedTouchButtonSingleton_t.add(touchButtonInput_l)
                    gameKeyEvent_l = touchButtonInput_l.getGameKeyEvent()
                    Self.downGameKeyEventHandler_TouchButtonRecognizer_t.fireEvent(gameKeyEvent_l)
                    Self.downGameKeyEventHandler_TouchButtonRecognizer_t.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent_l)
                End If
                Return True
            End If
                index :- 1
            Wend
        End If
        Return False
    End Method
End Type

Type TouchButtonRecognizer_S
    Global jinst:TouchButtonRecognizer_S

    Function jc:TouchButtonRecognizer_S()
        If jinst = Null Then
            jinst = New TouchButtonRecognizer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

