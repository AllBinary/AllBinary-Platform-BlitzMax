' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses ScreenCaptureImagesWorker ImageComparisonWorker MotionRectanglesWorker SaveImageComparisonWorker SaveMotionRectanglesResultsWorker TestInputForMotionRectanglesResultsWorker Exception

Type TestInputAutomationWorker Extends JObject
    Field captureWorker_TestInputAutomationWorker:ScreenCaptureImagesWorker
    Field imageComparisonWorker_TestInputAutomationWorker_t:ImageComparisonWorker
    Field motionRectanglesWorker_TestInputAutomationWorker_t:MotionRectanglesWorker
    Field changedPixelsImageComparisonResultsWorker_TestInputAutomationWorker:SaveImageComparisonWorker
    Field saveMotionRectanglesAsImagesWorker_TestInputAutomationWorker:SaveMotionRectanglesResultsWorker
    Field moveMouseToFirstMotionRectanglesResultsWorker_TestInputAutomationWorker:TestInputForMotionRectanglesResultsWorker
    

    Method jinit_TestInputAutomationWorker:TestInputAutomationWorker()
        Self.captureWorker_TestInputAutomationWorker = New ScreenCaptureImagesWorker.jinit_ScreenCaptureImagesWorker()
        Self.changedPixelsImageComparisonResultsWorker_TestInputAutomationWorker = New SaveImageComparisonWorker.jinit_SaveImageComparisonWorker()
        Self.saveMotionRectanglesAsImagesWorker_TestInputAutomationWorker = New SaveMotionRectanglesResultsWorker.jinit_SaveMotionRectanglesResultsWorker()
        Self.moveMouseToFirstMotionRectanglesResultsWorker_TestInputAutomationWorker = New TestInputForMotionRectanglesResultsWorker.jinit_TestInputForMotionRectanglesResultsWorker()
        Self.motionRectanglesWorker_TestInputAutomationWorker_t.addListenerInterface(Self.saveMotionRectanglesAsImagesWorker_TestInputAutomationWorker)
        Self.motionRectanglesWorker_TestInputAutomationWorker_t.addListenerInterface(Self.moveMouseToFirstMotionRectanglesResultsWorker_TestInputAutomationWorker)
        Self.imageComparisonWorker_TestInputAutomationWorker_t.addListenerInterface(Self.changedPixelsImageComparisonResultsWorker_TestInputAutomationWorker)
        Self.imageComparisonWorker_TestInputAutomationWorker_t.addListenerInterface(Self.motionRectanglesWorker_TestInputAutomationWorker_t)
        Self.captureWorker_TestInputAutomationWorker.addListenerInterface(Self.imageComparisonWorker_TestInputAutomationWorker_t)
        Return Self
    End Method
End Type

Type TestInputAutomationWorker_S
    Global jinst:TestInputAutomationWorker_S

    Function jc:TestInputAutomationWorker_S()
        If jinst = Null Then
            jinst = New TestInputAutomationWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

