' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses ProcessPaintable CompleteMotionGestureInputEventListenerInterface LogUtil CommonStrings InputMappingInterface TouchButtonsMappingPaintable TimeDelayHelper CompleteMotionGestureInputEventHandler BasicColor ForcedLogUtil EventStrings AllBinaryEventObject TouchMotionGestureFactory GameKeyCompleteMotionGestureInputEvent GameKey MotionGestureInput StringMaker StringUtil Exception CompleteMotionGestureInputEvent

Type TouchButtonsPaintableComposite Extends ProcessPaintable Implements CompleteMotionGestureInputEventListenerInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field inputMappingInterface_TouchButtonsPaintableComposite_t:InputMappingInterface
    Field touchButtonsPaintable:TouchButtonsMappingPaintable
    Field timeHelper_TouchButtonsPaintableComposite:TimeDelayHelper
    Field released_TouchButtonsPaintableComposite:Int
    Field METHOD_NAME_TouchButtonsPaintableComposite:String
    Field RELEASE__TouchButtonsPaintableComposite:String
    Field FAST_REPEAT_TouchButtonsPaintableComposite:String
    Field IGNORE_TouchButtonsPaintableComposite:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchButtonsPaintableComposite()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.timeHelper_TouchButtonsPaintableComposite = New TimeDelayHelper.jinit_TimeDelayHelper(250)
        Self.released_TouchButtonsPaintableComposite = True
        Self.METHOD_NAME_TouchButtonsPaintableComposite = "onCompleteMotionGestureInputEvent"
        Self.RELEASE__TouchButtonsPaintableComposite = "Ignoring: MotionGestureInput Release"
        Self.FAST_REPEAT_TouchButtonsPaintableComposite = "Ignoring: MotionGestureInput Repeated To Quickly"
        Self.IGNORE_TouchButtonsPaintableComposite = "Ignoring: Until Released"
    End Method
    

    Method jinit_TouchButtonsPaintableComposite:TouchButtonsPaintableComposite(inputMappingInterface_l:InputMappingInterface, basicColor_l:BasicColor)
        Self.jinit_ProcessPaintable()
        Self.jfields_TouchButtonsPaintableComposite()
        Self.inputMappingInterface_TouchButtonsPaintableComposite_t = inputMappingInterface_l
        CompleteMotionGestureInputEventHandler_S.getInstance().addListenerInterface(Self)
        Self.touchButtonsPaintable = New TouchButtonsMappingPaintable.jinit_TouchButtonsMappingPaintable(basicColor_l)
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_l:CompleteMotionGestureInputEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "onCompleteMotionGestureInputEvent")
            Local touchMotionGestureFactory_l:TouchMotionGestureFactory = TouchMotionGestureFactory_S.getInstance()
            Local gameKeyCompleteMotionGestureInputEvent_l:GameKeyCompleteMotionGestureInputEvent = GameKeyCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_l)
            Local gameKey_l:GameKey = gameKeyCompleteMotionGestureInputEvent_l.getGameKey()
            Local motionGestureInput_l:MotionGestureInput = completeMotionGestureInputEvent_l.getMotionGestureInput()
            If motionGestureInput_l = touchMotionGestureFactory_l.RELEASED Then
                Self.logUtil_t.putF(Self.RELEASE__TouchButtonsPaintableComposite, Self, Self.METHOD_NAME_TouchButtonsPaintableComposite)
                Self.released_TouchButtonsPaintableComposite = True
                Return
            End If
            If (motionGestureInput_l = TouchMotionGestureFactory_S.getInstance().NO_MOTION) And (Not Self.timeHelper_TouchButtonsPaintableComposite.isTimeTNT()) Then
                Self.logUtil_t.putF(Self.FAST_REPEAT_TouchButtonsPaintableComposite, Self, Self.METHOD_NAME_TouchButtonsPaintableComposite)
                Return
            End If
            If (Not Self.released_TouchButtonsPaintableComposite) Then
                Self.logUtil_t.putF(Self.IGNORE_TouchButtonsPaintableComposite, Self, Self.METHOD_NAME_TouchButtonsPaintableComposite)
                Return
            End If
            Self.released_TouchButtonsPaintableComposite = False
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("GameKey: ").append(StringUtil_S.getInstance().toString(gameKey_l)).append(" MotionGestureInput: ").append(StringUtil_S.getInstance().toString(motionGestureInput_l)).toString(), Self, Self.METHOD_NAME_TouchButtonsPaintableComposite)
            Self.inputMappingInterface_TouchButtonsPaintableComposite_t.processInputMapping(gameKey_l, motionGestureInput_l)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.METHOD_NAME_TouchButtonsPaintableComposite, e)
        End Try
    End Method
    

    Method process()
        CompleteMotionGestureInputEventHandler_S.getInstance().removeListener(Self)
    End Method
End Type

Type TouchButtonsPaintableComposite_S
    Global jinst:TouchButtonsPaintableComposite_S

    Function jc:TouchButtonsPaintableComposite_S()
        If jinst = Null Then
            jinst = New TouchButtonsPaintableComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

