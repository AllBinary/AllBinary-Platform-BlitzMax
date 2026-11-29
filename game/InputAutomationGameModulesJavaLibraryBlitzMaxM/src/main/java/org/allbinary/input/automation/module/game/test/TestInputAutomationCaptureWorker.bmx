' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game.test
' juses AbstractInputAutomationWorker LogUtil GenericProfileActions InputAutomationActionInterface ImageComparatorConstraintsInterface MotionRectangleConstraintsInterface Exception CapturedBufferedImagesCacheSingleton J2SECacheInterface HashMap Set GenericProfileAction GenericProfileActionScript BasicArrayList

Type TestInputAutomationCaptureWorker Extends AbstractInputAutomationWorker
    ' logUtil is the field of AbstractInputAutomationWorker
    Field genericProfileActions_TestInputAutomationCaptureWorker_t:GenericProfileActions
    Field MESSAGE_TestInputAutomationCaptureWorker:String
    Field PROCESS_DATA_WORKER_RESULTS_TestInputAutomationCaptureWorker:String
    Field IMAGE_AVAILABLE_SO_PROCESSING_TestInputAutomationCaptureWorker:String
    Field IMAGE_NOT_AVAILABLE_TestInputAutomationCaptureWorker:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TestInputAutomationCaptureWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.MESSAGE_TestInputAutomationCaptureWorker = "GenericInputAutomationCaptureWorker"
        Self.PROCESS_DATA_WORKER_RESULTS_TestInputAutomationCaptureWorker = "processDataWorkerResults"
        Self.IMAGE_AVAILABLE_SO_PROCESSING_TestInputAutomationCaptureWorker = "Image Available so processing"
        Self.IMAGE_NOT_AVAILABLE_TestInputAutomationCaptureWorker = "Image Not Available"
    End Method
    

    Method jinit_TestInputAutomationCaptureWorker:TestInputAutomationCaptureWorker(inputAutomationActionInterface_l:InputAutomationActionInterface, genericProfileActions_l:GenericProfileActions, imageComparatorConstraintsInterface_l:ImageComparatorConstraintsInterface, motionRectangleConstraintsInterface_l:MotionRectangleConstraintsInterface)
        Self.jinit_AbstractInputAutomationWorker(inputAutomationActionInterface_l)
        Self.jfields_TestInputAutomationCaptureWorker()
        Self.logUtil_t.putF(Self.MESSAGE_TestInputAutomationCaptureWorker, Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.setGenericProfileActions(genericProfileActions_l)
        Return Self
    End Method
    

    Method processDataWorkerResults()
        Local cacheInterface:J2SECacheInterface = J2SECacheInterface(CapturedBufferedImagesCacheSingleton_S.getInstance())
        If cacheInterface.keySet().size() > 0 Then
            Self.logUtil_t.putF(Self.IMAGE_AVAILABLE_SO_PROCESSING_TestInputAutomationCaptureWorker, Self, Self.PROCESS_DATA_WORKER_RESULTS_TestInputAutomationCaptureWorker)
            Local anyType:Object = cacheInterface.keySet().toArray()[0]
            Local hashMap_l:HashMap = Self.getGenericProfileActions().getHashMap()
            Local set_l:Set = hashMap_l.keySet()
            Local actionNameArray:Object[] = set_l.toArray()
            Local size:Int = actionNameArray.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local actionNameString:String = String(actionNameArray[index])
                Local genericProfileAction_l:GenericProfileAction = GenericProfileAction(hashMap_l.get(actionNameString))
                Local genericProfileActionScript_l:GenericProfileActionScript = genericProfileAction_l.getGenericProfileActionScript()
                Local vector:BasicArrayList = genericProfileActionScript_l.getProfileActionConditionInterfaceVector()
                    index :+ 1
                Wend
            End If
            cacheInterface.get(anyType)
        Else
            Self.logUtil_t.putF(Self.IMAGE_NOT_AVAILABLE_TestInputAutomationCaptureWorker, Self, Self.PROCESS_DATA_WORKER_RESULTS_TestInputAutomationCaptureWorker)
        End If
    End Method
    

    Method process()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.PROCESS)
        Self.startDataWorkers()
        Self.processDataWorkerResults()
    End Method
    

    Method getGenericProfileActions:GenericProfileActions()
        Return Self.genericProfileActions_TestInputAutomationCaptureWorker_t
    End Method
    

    Method setGenericProfileActions(genericProfileActions_l:GenericProfileActions)
        Self.genericProfileActions_TestInputAutomationCaptureWorker_t = genericProfileActions_l
    End Method
End Type

Type TestInputAutomationCaptureWorker_S
    Global jinst:TestInputAutomationCaptureWorker_S

    Function jc:TestInputAutomationCaptureWorker_S()
        If jinst = Null Then
            jinst = New TestInputAutomationCaptureWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

