' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses BasicEventHandler ImageComparisonResultsListener LogUtil CommonStrings BasicArrayListD BasicArrayList MotionRectangleConstraintsInterface ImageComparisonResultsEvent AllBinaryEventObject TimeDelayHelper ImageComparisonResult AllMotionRectangles AllMotionRectanglesResultsCacheSingleton MotionRectanglesResultsFrameCacheable ConsolidateMotionRectangles ConsolidatedMotionRectanglesResultsCacheSingleton ConstrainedMotionRectangles ConstrainedMotionRectanglesResultsCacheSingleton MotionRectanglesResultsEvent MotionRectangles CommonLabels Exception

Type MotionRectanglesWorker Extends BasicEventHandler Implements ImageComparisonResultsListener
    ' logUtil is the field of BasicEventHandler
    ' commonStrings is the field of BasicEventHandler
    Field imageComparisonInfoVector_MotionRectanglesWorker:BasicArrayList
    Field motionRectangleConstraintsInterface_MotionRectanglesWorker_t:MotionRectangleConstraintsInterface
    Field index_MotionRectanglesWorker:Long
    Field running_MotionRectanglesWorker:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MotionRectanglesWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.imageComparisonInfoVector_MotionRectanglesWorker = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_MotionRectanglesWorker:MotionRectanglesWorker(motionRectangleConstraintsInterface_l:MotionRectangleConstraintsInterface)
        Self.jinit_BasicEventHandler()
        Self.jfields_MotionRectanglesWorker()
        Self.motionRectangleConstraintsInterface_MotionRectanglesWorker_t = motionRectangleConstraintsInterface_l
        Return Self
    End Method
    

    Method onImageComparisonResultsEvent(imageComparisonResultsEvent_l:ImageComparisonResultsEvent)
        Self.imageComparisonInfoVector_MotionRectanglesWorker.add(imageComparisonResultsEvent_l)
        Self.run()
    End Method
    

    Method onEvent(allBinaryEventObject_l:AllBinaryEventObject)
        Self.onImageComparisonResultsEvent(ImageComparisonResultsEvent(allBinaryEventObject_l))
    End Method
    

    Method isRunning:Int()
        Return Self.running_MotionRectanglesWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_MotionRectanglesWorker = running
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            Local imageComparisonResultsEvent_l:ImageComparisonResultsEvent = ImageComparisonResultsEvent(Self.imageComparisonInfoVector_MotionRectanglesWorker.get(0))
            Local imageComparisonInfo:ImageComparisonResult = ImageComparisonResult(imageComparisonResultsEvent_l.getImageComparisonResult())
            Self.logUtil_t.putF(imageComparisonInfo.toString(), Self, Self.commonStrings_t.RUN)
            Local allMotionRectangles_l:AllMotionRectangles = New AllMotionRectangles.jinit_AllMotionRectangles(imageComparisonInfo)
            AllMotionRectanglesResultsCacheSingleton_S.getInstance().add(New MotionRectanglesResultsFrameCacheable.jinit_MotionRectanglesResultsFrameCacheable(allMotionRectangles_l, imageComparisonInfo.getFrameTwo()))
            Local consolidatedMotionRectangles:ConsolidateMotionRectangles = New ConsolidateMotionRectangles.jinit_ConsolidateMotionRectangles(allMotionRectangles_l)
            ConsolidatedMotionRectanglesResultsCacheSingleton_S.getInstance().add(New MotionRectanglesResultsFrameCacheable.jinit_MotionRectanglesResultsFrameCacheable(consolidatedMotionRectangles, imageComparisonInfo.getFrameTwo()))
            Local constrainedMotionRectangles_l:ConstrainedMotionRectangles = New ConstrainedMotionRectangles.jinit_ConstrainedMotionRectangles(Self.motionRectangleConstraintsInterface_MotionRectanglesWorker_t, consolidatedMotionRectangles)
            constrainedMotionRectangles_l.applyMotionRectangleConstraints(consolidatedMotionRectangles)
            ConstrainedMotionRectanglesResultsCacheSingleton_S.getInstance().add(New MotionRectanglesResultsFrameCacheable.jinit_MotionRectanglesResultsFrameCacheable(constrainedMotionRectangles_l, imageComparisonInfo.getFrameTwo()))
            Self.fireEvent(New MotionRectanglesResultsEvent.jinit_MotionRectanglesResultsEvent(Self, imageComparisonInfo.getFrameTwo(), MotionRectangles(constrainedMotionRectangles_l)))
            Self.imageComparisonInfoVector_MotionRectanglesWorker.remove(imageComparisonResultsEvent_l)
            Self.index_MotionRectanglesWorker :+ 1
            Self.logUtil_t.putF(CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT()), Self, Self.commonStrings_t.RUN)
            Self.setRunning(False)
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type MotionRectanglesWorker_S
    Global jinst:MotionRectanglesWorker_S

    Function jc:MotionRectanglesWorker_S()
        If jinst = Null Then
            jinst = New MotionRectanglesWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

