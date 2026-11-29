' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses MotionRectanglesResultsListener LogUtil CommonStrings BasicArrayList BasicArrayListD Exception MotionRectanglesResultsEvent AllBinaryEventObject TimeDelayHelper MotionRectangles Rectangle InputRobotFactory ABHashtable InputRobotInterface TempInputRobotNames InputEvent Thread KeyEvent CommonLabels

Type TestInputForMotionRectanglesResultsWorker Extends JObject Implements MotionRectanglesResultsListener
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field index_TestInputForMotionRectanglesResultsWorker:Long
    Field running_TestInputForMotionRectanglesResultsWorker:Int
    Field motionRectanglesVector_TestInputForMotionRectanglesResultsWorker:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TestInputForMotionRectanglesResultsWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TestInputForMotionRectanglesResultsWorker:TestInputForMotionRectanglesResultsWorker()
        Self.jfields_TestInputForMotionRectanglesResultsWorker()
        Self.motionRectanglesVector_TestInputForMotionRectanglesResultsWorker = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method getMotionRectanglesVector:BasicArrayList()
        Return Self.motionRectanglesVector_TestInputForMotionRectanglesResultsWorker
    End Method
    

    Method onMotionRectanglesImageComparisonResultsEvent(motionRectanglesImageComparisonResultsEvent:MotionRectanglesResultsEvent)
        Self.getMotionRectanglesVector().add(motionRectanglesImageComparisonResultsEvent.getMotionRectangles())
        Self.run()
    End Method
    

    Method onEvent(allBinaryEventObject_l:AllBinaryEventObject)
        Self.onMotionRectanglesImageComparisonResultsEvent(MotionRectanglesResultsEvent(allBinaryEventObject_l))
    End Method
    

    Method isRunning:Int()
        Return Self.running_TestInputForMotionRectanglesResultsWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_TestInputForMotionRectanglesResultsWorker = running
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            Local motionRectangles_l:MotionRectangles = MotionRectangles(Self.getMotionRectanglesVector().get(0))
            Local motionRectangleVector:BasicArrayList = motionRectangles_l.getVector()
            If motionRectangleVector.size() > 0 Then
                Local rectangle_l:Rectangle = Rectangle(motionRectangleVector.get(0))
                Local robotHashtable:ABHashtable = InputRobotFactory_S.getInstance().get()
                Local inputTypeNameArray:Object[] = robotHashtable.keySet().toArray()
                Local size:Int = inputTypeNameArray.Length
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < size
                    Local inputTypeNameString:String = String(inputTypeNameArray[index])
                    Local inputRobotInterface_l:InputRobotInterface = InputRobotInterface(robotHashtable.get(inputTypeNameString))
                    inputRobotInterface_l.mouseMoveToTarget(rectangle_l)
                    If (inputRobotInterface_l.getName()).Compare(TempInputRobotNames_S.jc().DX_NAME) = 0 Then
                        inputRobotInterface_l.mousePress(InputEvent_S.jc().BUTTON1_MASK)
                        Thread_S.sleep(300)
                        inputRobotInterface_l.mouseRelease(InputEvent_S.jc().BUTTON1_MASK)
                        inputRobotInterface_l.mousePress(InputEvent_S.jc().BUTTON2_MASK)
                        Thread_S.sleep(300)
                        inputRobotInterface_l.mouseRelease(InputEvent_S.jc().BUTTON2_MASK)
                        inputRobotInterface_l.mousePress(InputEvent_S.jc().BUTTON3_MASK)
                        Thread_S.sleep(300)
                        inputRobotInterface_l.mouseRelease(InputEvent_S.jc().BUTTON3_MASK)
                        inputRobotInterface_l.keyPress(KeyEvent_S.jc().VK_1)
                        Thread_S.sleep(300)
                        inputRobotInterface_l.keyRelease(KeyEvent_S.jc().VK_1)
                        inputRobotInterface_l.keyPress(KeyEvent_S.jc().VK_2)
                        Thread_S.sleep(300)
                        inputRobotInterface_l.keyRelease(KeyEvent_S.jc().VK_2)
                        inputRobotInterface_l.keyPress(KeyEvent_S.jc().VK_3)
                        Thread_S.sleep(300)
                        inputRobotInterface_l.keyRelease(KeyEvent_S.jc().VK_3)
                        inputRobotInterface_l.keyPress(KeyEvent_S.jc().VK_4)
                        Thread_S.sleep(300)
                        inputRobotInterface_l.keyRelease(KeyEvent_S.jc().VK_4)
                        inputRobotInterface_l.keyPress(KeyEvent_S.jc().VK_F1)
                        Thread_S.sleep(300)
                        inputRobotInterface_l.keyRelease(KeyEvent_S.jc().VK_F1)
                    End If
                        index :+ 1
                    Wend
                End If
            End If
            Self.index_TestInputForMotionRectanglesResultsWorker :+ 1
            Self.getMotionRectanglesVector().remove(motionRectangles_l)
            Self.logUtil_t.putF(CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT()), Self, Self.commonStrings_t.RUN)
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type TestInputForMotionRectanglesResultsWorker_S
    Global jinst:TestInputForMotionRectanglesResultsWorker_S

    Function jc:TestInputForMotionRectanglesResultsWorker_S()
        If jinst = Null Then
            jinst = New TestInputForMotionRectanglesResultsWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

