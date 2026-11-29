' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic
' juses AbstractInputAutomationWorker LogUtil JLong GenericProfile GenericProfileCaptureWorkerFactory ImageComparisonWorker MotionRectanglesWorker BasicArrayList GenericProfileDataWorkerType InputAutomationActionInterface MotionRectangleConstraintsInterface ImageComparatorConstraintsInterface Exception CapturedBufferedImagesCacheSingleton J2SECacheInterface HashMap Set GenericProfileAction GenericProfileActionScript CaptureWorkerUtil

Type GenericInputAutomationWorker Extends AbstractInputAutomationWorker
    ' logUtil is the field of AbstractInputAutomationWorker
    Field PROCESS_DATA_WORKER_RESULTS:String
    Field lastFrame_GenericInputAutomationWorker:JLong
    Field frame_GenericInputAutomationWorker:JLong
    Field genericProfile_GenericInputAutomationWorker_t:GenericProfile

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericInputAutomationWorker()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.PROCESS_DATA_WORKER_RESULTS = "processDataWorkerResults"
        Self.lastFrame_GenericInputAutomationWorker = New JLong.jinit_JLong(-1)
    End Method
    

    Method jinit_GenericInputAutomationWorker:GenericInputAutomationWorker(inputAutomationActionInterface_l:InputAutomationActionInterface, genericProfile_l:GenericProfile, motionRectangleConstraintsInterface_l:MotionRectangleConstraintsInterface, imageComparatorConstraintsInterface_l:ImageComparatorConstraintsInterface)
        Self.jinit_AbstractInputAutomationWorker(inputAutomationActionInterface_l)
        Self.jfields_GenericInputAutomationWorker()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.setCaptureWorker(GenericProfileCaptureWorkerFactory_S.getInstance(genericProfile_l))
        Self.setInputAutomationActionInterface(inputAutomationActionInterface_l)
        Self.setImageComparisonWorker(New ImageComparisonWorker.jinit_ImageComparisonWorker(imageComparatorConstraintsInterface_l))
        Self.setMotionRectanglesWorker(New MotionRectanglesWorker.jinit_MotionRectanglesWorker(motionRectangleConstraintsInterface_l))
        Self.setGenericProfile(genericProfile_l)
        Local vector:BasicArrayList = Self.getGenericProfile().getGenericProfileDataWorkerTypeVector()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local genericProfileDataWorkerType_l:GenericProfileDataWorkerType = GenericProfileDataWorkerType(vector.get(index))
            Self.logUtil_t.putF("Adding Listener: " + JR.str(genericProfileDataWorkerType_l), Self, Self.commonStrings_t.CONSTRUCTOR)
            If genericProfileDataWorkerType_l = GenericProfileDataWorkerType_S.jc().COMPARISON Then
                Self.getCaptureWorker().addListenerInterface(Self.getImageComparisonWorker())
            ElseIf genericProfileDataWorkerType_l = GenericProfileDataWorkerType_S.jc().MOTION Then
                Self.getImageComparisonWorker().addListenerInterface(Self.getMotionRectanglesWorker())
            End If
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method processDataWorkerResults()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.PROCESS_DATA_WORKER_RESULTS)
        Self.waitForDataWorkers()
        Local cacheInterface:J2SECacheInterface = J2SECacheInterface(CapturedBufferedImagesCacheSingleton_S.getInstance())
        Local keyArray:Object[] = cacheInterface.keySet().toArray()
        If keyArray.Length > 0 Then
            Self.logUtil_t.putF("Image Available", Self, Self.PROCESS_DATA_WORKER_RESULTS)
            Self.setFrame(JLong(keyArray[keyArray.Length - 1]))
            If Self.getFrame() > Self.lastFrame_GenericInputAutomationWorker Then
                Self.logUtil_t.putF("Processing new frame: " + JR.str(Self.getFrame()), Self, Self.PROCESS_DATA_WORKER_RESULTS)
                Local hashMap_l:HashMap = Self.getGenericProfile().getGenericProfileActions().getHashMap()
                Local set_l:Set = hashMap_l.keySet()
                Self.logUtil_t.putF(("Processing " + String(set_l.size())) + "Actions", Self, Self.PROCESS_DATA_WORKER_RESULTS)
                Local actionNameArray:Object[] = set_l.toArray()
                Local size:Int = actionNameArray.Length
                If 1 Then
                    Local index:Int = 0
                    #jl2
                    While index < size
                    Local actionNameString:String = String(actionNameArray[index])
                    Self.logUtil_t.putF("Processing Action: " + actionNameString, Self, Self.PROCESS_DATA_WORKER_RESULTS)
                    Local genericProfileAction_l:GenericProfileAction = GenericProfileAction(hashMap_l.get(actionNameString))
                    Local genericProfileActionScript_l:GenericProfileActionScript = genericProfileAction_l.getGenericProfileActionScript()
                    Local vector:BasicArrayList = genericProfileActionScript_l.getProfileActionConditionInterfaceVector()
                    CaptureWorkerUtil_S.processProfileActionConditions(vector, Self.getFrame())
                        index :+ 1
                    Wend
                End If
                Self.lastFrame_GenericInputAutomationWorker = Self.getFrame()
            End If
        Else
            Self.logUtil_t.putF("Image Not Available", Self, Self.PROCESS_DATA_WORKER_RESULTS)
        End If
    End Method
    

    Method process()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.PROCESS)
        Self.startDataWorkers()
        Self.processDataWorkerResults()
    End Method
    

    Method getGenericProfile:GenericProfile()
        Return Self.genericProfile_GenericInputAutomationWorker_t
    End Method
    

    Method setGenericProfile(genericProfile_l:GenericProfile)
        Self.genericProfile_GenericInputAutomationWorker_t = genericProfile_l
    End Method
    

    Method getFrame:JLong()
        Return Self.frame_GenericInputAutomationWorker
    End Method
    

    Method setFrame(frame:JLong)
        Self.frame_GenericInputAutomationWorker = frame
    End Method
End Type

Type GenericInputAutomationWorker_S
    Global jinst:GenericInputAutomationWorker_S

    Function jc:GenericInputAutomationWorker_S()
        If jinst = Null Then
            jinst = New GenericInputAutomationWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

