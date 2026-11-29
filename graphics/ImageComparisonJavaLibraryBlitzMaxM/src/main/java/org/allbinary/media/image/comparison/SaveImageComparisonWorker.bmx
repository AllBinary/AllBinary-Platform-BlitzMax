' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses ImageComparisonResultsListener LogUtil CommonStrings BasicArrayListD BasicArrayList ImageComparisonResultsEvent AllBinaryEventObject TimeDelayHelper ImageComparisonResult ComparisonImageInputOutput CommonLabels Exception

Type SaveImageComparisonWorker Extends JObject Implements ImageComparisonResultsListener
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field running_SaveImageComparisonWorker:Int
    Field imageComparisonInfoVector_SaveImageComparisonWorker:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SaveImageComparisonWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.imageComparisonInfoVector_SaveImageComparisonWorker = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_SaveImageComparisonWorker:SaveImageComparisonWorker()
        Self.jfields_SaveImageComparisonWorker()
        Return Self
    End Method
    

    Method onImageComparisonResultsEvent(imageComparisonResultsEvent_l:ImageComparisonResultsEvent)
        Self.imageComparisonInfoVector_SaveImageComparisonWorker.add(imageComparisonResultsEvent_l)
        Self.run()
    End Method
    

    Method onEvent(allBinaryEventObject_l:AllBinaryEventObject)
        Self.onImageComparisonResultsEvent(ImageComparisonResultsEvent(allBinaryEventObject_l))
    End Method
    

    Method isRunning:Int()
        Return Self.running_SaveImageComparisonWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_SaveImageComparisonWorker = running
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            Local imageComparisonResultsEvent_l:ImageComparisonResultsEvent = ImageComparisonResultsEvent(Self.imageComparisonInfoVector_SaveImageComparisonWorker.get(0))
            Local imageComparisonInfo:ImageComparisonResult = imageComparisonResultsEvent_l.getImageComparisonResult()
            Self.logUtil_t.putF(imageComparisonInfo.toString(), Self, Self.commonStrings_t.RUN)
            New ComparisonImageInputOutput.jinit_ComparisonImageInputOutput().save(imageComparisonInfo, imageComparisonInfo.getFrameTwo())
            Self.imageComparisonInfoVector_SaveImageComparisonWorker.remove(imageComparisonInfo)
            Self.logUtil_t.putF(CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT()), Self, Self.commonStrings_t.RUN)
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type SaveImageComparisonWorker_S
    Global jinst:SaveImageComparisonWorker_S

    Function jc:SaveImageComparisonWorker_S()
        If jinst = Null Then
            jinst = New SaveImageComparisonWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

