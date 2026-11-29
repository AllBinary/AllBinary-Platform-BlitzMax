' Generated Code Do Not Modify
' package org.allbinary.media.image.search
' juses BasicEventHandler ImageComparisonResultsListener LogUtil CommonStrings BasicArrayList ImageComparisonSearchConstraintsInterface BasicArrayListD ImageComparisonResultsEvent AllBinaryEventObject TimeDelayHelper ImageComparisonResult BufferedImage CommonLabels Exception

Type ImageComparisonSearchWorker Extends BasicEventHandler Implements ImageComparisonResultsListener
    ' logUtil is the field of BasicEventHandler
    ' commonStrings is the field of BasicEventHandler
    Field imageComparisonInfoVector_ImageComparisonSearchWorker:BasicArrayList
    Field index_ImageComparisonSearchWorker:Long
    Field running_ImageComparisonSearchWorker:Int
    Field imageSearchConstraintsInterface_ImageComparisonSearchWorker:ImageComparisonSearchConstraintsInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageComparisonSearchWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ImageComparisonSearchWorker:ImageComparisonSearchWorker(imageSearchConstraintsInterface:ImageComparisonSearchConstraintsInterface)
        Self.jinit_BasicEventHandler()
        Self.jfields_ImageComparisonSearchWorker()
        Self.imageComparisonInfoVector_ImageComparisonSearchWorker = New BasicArrayListD.jinit_BasicArrayListD()
        Self.imageSearchConstraintsInterface_ImageComparisonSearchWorker = imageSearchConstraintsInterface
        Return Self
    End Method
    

    Method onImageComparisonResultsEvent(imageComparisonResultsEvent_l:ImageComparisonResultsEvent)
        Self.imageComparisonInfoVector_ImageComparisonSearchWorker.add(imageComparisonResultsEvent_l.getImageComparisonResult())
        Self.run()
    End Method
    

    Method onEvent(allBinaryEventObject_l:AllBinaryEventObject)
        Self.onImageComparisonResultsEvent(ImageComparisonResultsEvent(allBinaryEventObject_l))
    End Method
    

    Method isRunning:Int()
        Return Self.running_ImageComparisonSearchWorker
    End Method
    

    Method setRunning(running:Int)
        Self.running_ImageComparisonSearchWorker = running
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.RUN)
            Self.setRunning(True)
            Local timeHelper:TimeDelayHelper = New TimeDelayHelper.jinit_TimeDelayHelper(1000)
            timeHelper.setStartTimeTNT()
            Local imageComparisonInfo:ImageComparisonResult = ImageComparisonResult(Self.imageComparisonInfoVector_ImageComparisonSearchWorker.get(0))
            Self.logUtil_t.putF(imageComparisonInfo.toString(), Self, Self.commonStrings_t.RUN)
            Local latestBufferedImage:BufferedImage = imageComparisonInfo.getBufferedImages()[1]
            Self.imageComparisonInfoVector_ImageComparisonSearchWorker.remove(imageComparisonInfo)
            Self.index_ImageComparisonSearchWorker :+ 1
            Self.logUtil_t.putF(CommonLabels_S.getInstance().ELAPSED + String(timeHelper.getElapsedTNT()), Self, Self.commonStrings_t.RUN)
            Self.setRunning(False)
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
End Type

Type ImageComparisonSearchWorker_S
    Global jinst:ImageComparisonSearchWorker_S

    Function jc:ImageComparisonSearchWorker_S()
        If jinst = Null Then
            jinst = New ImageComparisonSearchWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

