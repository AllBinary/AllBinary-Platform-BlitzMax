' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses MotionRectanglesResultsListener LogUtil CommonStrings BasicArrayList BasicArrayListD MotionRectanglesResultsEvent AllBinaryEventObject TimeDelayHelper MotionRectangles MotionRectanglesImageInputOutput CommonLabels Exception

Type SaveMotionRectanglesResultsWorker Extends JObject Implements MotionRectanglesResultsListener
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field running_SaveMotionRectanglesResultsWorker:Int
    Field motionRectanglesVector_SaveMotionRectanglesResultsWorker:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SaveMotionRectanglesResultsWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_SaveMotionRectanglesResultsWorker:SaveMotionRectanglesResultsWorker()
        Self.jfields_SaveMotionRectanglesResultsWorker()
        Self.motionRectanglesVector_SaveMotionRectanglesResultsWorker = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method getMotionRectanglesVector:BasicArrayList()
        Return Self.motionRectanglesVector_SaveMotionRectanglesResultsWorker
    End Method
    

    Method onMotionRectanglesImageComparisonResultsEvent(motionRectanglesResultsEvent_l:MotionRectanglesResultsEvent)
        Self.getMotionRectanglesVector().add(motionRectanglesResultsEvent_l)
        Self.run()
    End Method
    

    Method onEvent(allBinaryEventObject_l:AllBinaryEventObject)
        Self.onMotionRectanglesImageComparisonResultsEvent(MotionRectanglesResultsEvent(allBinaryEventObject_l))
    End Method
    

    Method isRunning:Int()
        Return Self.running_SaveMotionRectanglesResultsWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_SaveMotionRectanglesResultsWorker = running
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            Local motionRectanglesResultsEvent_l:MotionRectanglesResultsEvent = MotionRectanglesResultsEvent(Self.getMotionRectanglesVector().get(0))
            Local motionRectangles_l:MotionRectangles = motionRectanglesResultsEvent_l.getMotionRectangles()
            New MotionRectanglesImageInputOutput.jinit_MotionRectanglesImageInputOutput().save(motionRectangles_l, motionRectanglesResultsEvent_l.getFrame())
            Self.getMotionRectanglesVector().remove(motionRectangles_l)
            Self.logUtil_t.putF(CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT()), Self, Self.commonStrings_t.RUN)
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type SaveMotionRectanglesResultsWorker_S
    Global jinst:SaveMotionRectanglesResultsWorker_S

    Function jc:SaveMotionRectanglesResultsWorker_S()
        If jinst = Null Then
            jinst = New SaveMotionRectanglesResultsWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

