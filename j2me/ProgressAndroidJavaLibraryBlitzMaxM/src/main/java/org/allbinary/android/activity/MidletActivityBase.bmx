' Generated Code Do Not Modify
' package org.allbinary.android.activity
' juses Activity GameFeatureListenerInterface GameInitializedListenerInterface SimpleProgressActivityInterface KeyInputViewCompositeInterface GenericMotionEventVerifyInterface GameFeatureEvent AllBinaryEventObject GameInitializedEvent Exception RuntimeException View MotionEvent

Type MidletActivityBase Extends Activity Implements GameFeatureListenerInterface, GameInitializedListenerInterface, SimpleProgressActivityInterface, KeyInputViewCompositeInterface, GenericMotionEventVerifyInterface

    Method jinit_MidletActivityBase:MidletActivityBase()
        Self.jinit_Activity()
        Return Self
    End Method
    

    Method onGameFeatureChange(gameFeatureEvent_l:GameFeatureEvent)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
    End Method
    

    Method onGameInitialized(gameInitializedEvent_l:GameInitializedEvent)
    End Method
    

    Method onSetProgress(value:Int, text:String)
    End Method
    

    Method onDismissProgress(animationSequence:Int[])
    End Method
    

    Method onShowProgress(indeterminate:Int, animationSequence:Int[])
    End Method
    

    Method getRootView:View()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getView:View()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setKeyInputView(keyInputView:View)
    End Method
    

    Method onGenericMotionEvent:Int(event:MotionEvent)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type MidletActivityBase_S
    Global jinst:MidletActivityBase_S

    Function jc:MidletActivityBase_S()
        If jinst = Null Then
            jinst = New MidletActivityBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

