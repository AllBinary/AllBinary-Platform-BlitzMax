' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses BasicMenuInputProcessor GameKeyEventFactory TimeDelayHelper InputFeatureFactory ScrollSelectionForm BasicArrayList MyCanvas Canvas PrimaryPlayerQueueFactory SelectSound Exception CommandCurrentSelectionForm Command Features OpenGLFeatureFactory SWTUtil GameCommandsFactory PrimaryThreadPool CommandRunnable GameKeyEvent MotionGestureEvent TouchMotionGestureFactory MotionGestureInput GPoint StringMaker

Type CommandFormInputProcessor Extends BasicMenuInputProcessor
    Field MOTION_GESTURE_SOURCE_ID_CommandFormInputProcessor:Int
    Field CLICK_DELAY_CommandFormInputProcessor:Int
    Field clickTimeHelper_CommandFormInputProcessor:TimeDelayHelper
    Field DOUBLE_CLICK_DELAY_CommandFormInputProcessor:Int
    Field doubleClickTimeHelper_CommandFormInputProcessor:TimeDelayHelper
    Field isSingleKeyProcessing:Int
    Field form_CommandFormInputProcessor:ScrollSelectionForm
    Field hasPressed_CommandFormInputProcessor:Int
    Field PROCESS_COMMAND_CommandFormInputProcessor:String
    Field NAME_LABEL_CommandFormInputProcessor:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommandFormInputProcessor()
        Self.MOTION_GESTURE_SOURCE_ID_CommandFormInputProcessor = GameKeyEventFactory_S.getInstance().MOTION_GESTURE_SOURCE_ID
        Self.CLICK_DELAY_CommandFormInputProcessor = 150
        Self.clickTimeHelper_CommandFormInputProcessor = New TimeDelayHelper.jinit_TimeDelayHelper(Self.CLICK_DELAY_CommandFormInputProcessor)
        Self.DOUBLE_CLICK_DELAY_CommandFormInputProcessor = 1200
        Self.doubleClickTimeHelper_CommandFormInputProcessor = New TimeDelayHelper.jinit_TimeDelayHelper(Self.DOUBLE_CLICK_DELAY_CommandFormInputProcessor)
        Self.isSingleKeyProcessing = InputFeatureFactory_S.getInstance().isSingleKeyProcessing()
        Self.hasPressed_CommandFormInputProcessor = False
        Self.PROCESS_COMMAND_CommandFormInputProcessor = "processCommand"
        Self.NAME_LABEL_CommandFormInputProcessor = " ScrollSelectionForm: "
    End Method
    

    Method jinit_CommandFormInputProcessor:CommandFormInputProcessor(gameKeyEventList:BasicArrayList, playerInputId:Int, gameCanvas:MyCanvas, form:ScrollSelectionForm)
        Self.jinit_BasicMenuInputProcessor(gameKeyEventList, playerInputId, gameCanvas)
        Self.jfields_CommandFormInputProcessor()
        Self.form_CommandFormInputProcessor = form
        Return Self
    End Method
    

    Method processInput:Int(key:Int)
        If (((key = Canvas_S.jc().LEFT) Or (key = Canvas_S.jc().RIGHT)) Or (key = Canvas_S.jc().UP)) Or (key = Canvas_S.jc().DOWN) Then
            PrimaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
            Self.form_CommandFormInputProcessor.processInputKey(key)
            Return 1
        ElseIf key = Canvas_S.jc().FIRE Then
            PrimaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
            Return Self.processCommand()
        End If
        Return 0
    End Method
    

    Method processCommand:Int()
        Local commandCurrentSelectionForm_l:CommandCurrentSelectionForm = CommandCurrentSelectionForm(Self.form_CommandFormInputProcessor)
        Local command_l:Command = commandCurrentSelectionForm_l.getSelectedCommand()
        Self.logUtil_t.putF(command_l.toString(), Self, Self.PROCESS_COMMAND_CommandFormInputProcessor)
        Local features_l:Features = Features_S.getInstance()
        Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
        If (SWTUtil_S.jc().isSWT And features_l.isFeature(openGLFeatureFactory_l.OPENGL)) And (command_l <> GameCommandsFactory_S.getInstance().EXIT_COMMAND) Then
            New CommandRunnable.jinit_CommandRunnable(Self, command_l).run()
        Else
            PrimaryThreadPool_S.getInstance().runTask(New CommandRunnable.jinit_CommandRunnable(Self, command_l))
        End If
        If command_l = GameCommandsFactory_S.getInstance().QUIT_COMMAND Then
            Return -1
        Else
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
                key = gameKeyEvent_l.getKey()
                If gameKeyEvent_l.getSourceId() <> Self.MOTION_GESTURE_SOURCE_ID_CommandFormInputProcessor Then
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
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.PROCESS_INPUT, e)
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
        Local touchMotionGestureFactory_l:TouchMotionGestureFactory = TouchMotionGestureFactory_S.getInstance()
        Local motionGestureInput_l:MotionGestureInput = motionGestureEvent_l.getMotionGesture()
        If motionGestureInput_l = touchMotionGestureFactory_l.RELEASED Then
            Local point:GPoint = motionGestureEvent_l.getCurrentPoint()
            If Self.form_CommandFormInputProcessor.isInForm(point) Then
                Local index:Int = Self.form_CommandFormInputProcessor.getSelectedIndexForPoint(point)
                If index <> -1 Then
                    PrimaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
                    If index = Self.form_CommandFormInputProcessor.getSelectedIndex() Then
                        If Self.clickTimeHelper_CommandFormInputProcessor.isTimeTNT() Then
                            Self.processCommand()
                        End If
                    Else
                        Self.form_CommandFormInputProcessor.setSelectedIndex(index)
                    End If
                Else
                End If
            End If
            If Self.hasPressed_CommandFormInputProcessor Then
                If (Not Self.doubleClickTimeHelper_CommandFormInputProcessor.isTimeTNT()) Then
                    Self.logUtil_t.putF("Double Press", Self, Self.gameInputStrings_t.PROCESS_MOTION_INPUT)
                    Self.processCommand()
                End If
                Self.doubleClickTimeHelper_CommandFormInputProcessor.delay = Self.DOUBLE_CLICK_DELAY_CommandFormInputProcessor
                Self.doubleClickTimeHelper_CommandFormInputProcessor.setStartTimeTNT()
            End If
            Self.hasPressed_CommandFormInputProcessor = False
        ElseIf motionGestureInput_l = touchMotionGestureFactory_l.PRESSED Then
            Self.doubleClickTimeHelper_CommandFormInputProcessor.delay = 0
            Self.hasPressed_CommandFormInputProcessor = True
        End If
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(Super.toString()).append(Self.NAME_LABEL_CommandFormInputProcessor).append(Self.form_CommandFormInputProcessor.toString()).toString()
    End Method
End Type

Type CommandFormInputProcessor_S
    Global jinst:CommandFormInputProcessor_S

    Function jc:CommandFormInputProcessor_S()
        If jinst = Null Then
            jinst = New CommandFormInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

