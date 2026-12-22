' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses BasicMenuInputProcessor RectangleCollisionUtil TimeDelayHelper Rectangle BasicArrayList MyCanvas Canvas AllBinaryGameCanvas Exception GameKeyEvent GameInputStrings MotionGestureEvent TouchMotionGestureFactory MotionGestureInput GPoint

Type PopupMenuInputProcessor Extends BasicMenuInputProcessor
    Field rectangleCollisionUtil_PopupMenuInputProcessor_t:RectangleCollisionUtil
    Field CLICK_DELAY_PopupMenuInputProcessor:Int
    Field clickTimeHelper_PopupMenuInputProcessor:TimeDelayHelper
    Field rectangle_PopupMenuInputProcessor_t:Rectangle

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PopupMenuInputProcessor()
        Self.rectangleCollisionUtil_PopupMenuInputProcessor_t = RectangleCollisionUtil_S.getInstance()
        Self.CLICK_DELAY_PopupMenuInputProcessor = 120
        Self.clickTimeHelper_PopupMenuInputProcessor = New TimeDelayHelper.jinit_TimeDelayHelper(Self.CLICK_DELAY_PopupMenuInputProcessor)
    End Method
    

    Method jinit_PopupMenuInputProcessor:PopupMenuInputProcessor(gameKeyEventList:BasicArrayList, playerInputId:Int, gameCanvas:MyCanvas, rectangle_l:Rectangle)
        Self.jinit_BasicMenuInputProcessor(gameKeyEventList, playerInputId, gameCanvas)
        Self.jfields_PopupMenuInputProcessor()
        Self.rectangle_PopupMenuInputProcessor_t = rectangle_l
        Return Self
    End Method
    

    Method init(rectangle_l:Rectangle)
        Self.rectangle_PopupMenuInputProcessor_t = rectangle_l
    End Method
    

    Method processInput:Int(key:Int)
        If key = Canvas_S.jc().KEY_STAR Then
            Local gameCanvas:AllBinaryGameCanvas = jcast_PopupMenuInputProcessor_allbinarygamecanvas(Self.getCanvas())
            gameCanvas.toggleMenu()
            Return 1
        End If
        Return 0
    End Method
    

    Method processInputList:Int()
        Try
            Local motionInputsIndex:Int = Self.processMotionInputs()
            Local list:BasicArrayList = Self.getGameKeyEventList()
            Local size:Int = list.size()
            Local key:Int = 0
            Local gameKeyEvent_l:GameKeyEvent
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                gameKeyEvent_l = GameKeyEvent(list.objectArray[index])
                If gameKeyEvent_l <> Null Then
                    key = gameKeyEvent_l.getKey()
                    If Self.processInput(key) = 1 Then
                        Exit jl1
                    End If
                End If
                    index :+ 1
                Wend
            End If
            Self.clear()
            If (size > 0) Or (motionInputsIndex >= 0) Then
                Return 1
            Else
                Return -1
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, GameInputStrings_S.getInstance().PROCESS_INPUT, e)
            Return -1
        End Try
        Return 0
    End Method
    

    Method processMotionInputs:Int()
        Local lastIndex:Int = Self.motionGestureEventList.size() - 1
        If lastIndex >= 0 Then
            Local motionGestureEvent_l:MotionGestureEvent = MotionGestureEvent(Self.motionGestureEventList.objectArray[lastIndex])
            Self.processMotionInput(motionGestureEvent_l)
        End If
        Self.motionGestureEventList.clear()
        Return lastIndex
    End Method
    

    Method processMotionInput(motionGestureEvent_l:MotionGestureEvent)
        If motionGestureEvent_l = Null Then
            Self.logUtil_t.putF("Exception: Bug", Self, Self.gameInputStrings_t.PROCESS_MOTION_INPUT)
            Return
        End If
        Local touchMotionGestureFactory_l:TouchMotionGestureFactory = TouchMotionGestureFactory_S.getInstance()
        Local motionGestureInput_l:MotionGestureInput = motionGestureEvent_l.getMotionGesture()
        If motionGestureInput_l = touchMotionGestureFactory_l.RELEASED Then
            Local point:GPoint = motionGestureEvent_l.getCurrentPoint()
            Local rectPoint:GPoint = Self.rectangle_PopupMenuInputProcessor_t.getPoint()
            Local jhaN84051:Int = rectPoint.getX(); Local jhaN84067:Int = rectPoint.getY(); Local jhaN84083:Int = Self.rectangle_PopupMenuInputProcessor_t.getMaxX() + 20; Local jhaN84115:Int = Self.rectangle_PopupMenuInputProcessor_t.getMaxY(); Local jhaN84134:Int = point.getX(); If Self.rectangleCollisionUtil_PopupMenuInputProcessor_t.isInside(jhaN84051, jhaN84067, jhaN84083, jhaN84115, jhaN84134, point.getY()) Then
                If Self.clickTimeHelper_PopupMenuInputProcessor.isTimeTNT() Then
                    Local gameCanvas:AllBinaryGameCanvas = jcast_PopupMenuInputProcessor_allbinarygamecanvas(Self.getCanvas())
                    gameCanvas.toggleMenu()
                End If
            End If
        End If
    End Method
End Type

Type PopupMenuInputProcessor_S
    Global jinst:PopupMenuInputProcessor_S

    Function jc:PopupMenuInputProcessor_S()
        If jinst = Null Then
            jinst = New PopupMenuInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_PopupMenuInputProcessor_allbinarygamecanvas:AllBinaryGameCanvas(o:Object)
    Return AllBinaryGameCanvas(o)
End Function

