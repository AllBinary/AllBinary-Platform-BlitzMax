' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses CommandFormInputProcessor TimeDelayHelper GameCommandCanvas BasicArrayList ScrollSelectionForm Exception GameKeyEvent MotionGestureEvent

Type ImmediateCommandFormInputProcessor Extends CommandFormInputProcessor
    Field timeHelper_ImmediateCommandFormInputProcessor:TimeDelayHelper
    Field gameCommandCanvas_t:GameCommandCanvas

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImmediateCommandFormInputProcessor()
        Self.timeHelper_ImmediateCommandFormInputProcessor = New TimeDelayHelper.jinit_TimeDelayHelper(25)
    End Method
    

    Method jinit_ImmediateCommandFormInputProcessor:ImmediateCommandFormInputProcessor(gameKeyEventList:BasicArrayList, playerInputId:Int, gameCommandCanvas_l:GameCommandCanvas, form:ScrollSelectionForm)
        Self.jinit_CommandFormInputProcessor(gameKeyEventList, playerInputId, gameCommandCanvas_l, form)
        Self.jfields_ImmediateCommandFormInputProcessor()
        Self.gameCommandCanvas_t = gameCommandCanvas_l
        Return Self
    End Method
    

    Method onPressGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Try
            Super.onPressGameKeyEvent(gameKeyEvent_l)
            If Self.timeHelper_ImmediateCommandFormInputProcessor.isTimeTNT() Then
                Self.processInputList()
                Self.gameCommandCanvas_t.repaintBehavior_t.onChangeRepaint(Self.getCanvas())
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.ON_PRESS_GAME_KEY, e)
        End Try
    End Method
    

    Method onDownGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Try
            Super.onDownGameKeyEvent(gameKeyEvent_l)
            If Self.timeHelper_ImmediateCommandFormInputProcessor.isTimeTNT() Then
                Self.processInputList()
                Self.gameCommandCanvas_t.repaintBehavior_t.onChangeRepaint(Self.getCanvas())
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.ON_DOWN_GAME_KEY, e)
        End Try
    End Method
    

    Method onUpGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Try
            Super.onUpGameKeyEvent(gameKeyEvent_l)
            If Self.timeHelper_ImmediateCommandFormInputProcessor.isTimeTNT() Then
                Self.processInputList()
                Self.gameCommandCanvas_t.repaintBehavior_t.onChangeRepaint(Self.getCanvas())
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.ON_UP_GAME_KEY, e)
        End Try
    End Method
    

    Method onMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
        Try
            Super.onMotionGestureEvent(motionGestureEvent_l)
            If Self.timeHelper_ImmediateCommandFormInputProcessor.isTimeTNT() Then
                Self.processInputList()
                Self.gameCommandCanvas_t.repaintBehavior_t.onChangeRepaint(Self.getCanvas())
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "onMotionGestureEvent", e)
        End Try
    End Method
End Type

Type ImmediateCommandFormInputProcessor_S
    Global jinst:ImmediateCommandFormInputProcessor_S

    Function jc:ImmediateCommandFormInputProcessor_S()
        If jinst = Null Then
            jinst = New ImmediateCommandFormInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

